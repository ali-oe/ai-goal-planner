//
//  Network.swift
//  AIList
//
//  Created by Ali Ötgün on 10.10.25.
//

import Foundation
import Observation

@Observable final class Network {
    private let baseURL: String = "https://gpu.aet.cit.tum.de"
    private let chatEndpoint: String = "/api/v1/chat/completions"
    private let model: String = "llama3.3:latest"
    private let apiKey: String
    private let session = URLSession.shared

    init(apiKey: String) {
        self.apiKey = apiKey
    }

    func sendMessage(text: String) async throws -> String {
        // Combine baseURL with endpoint
        guard let url = URL(string: baseURL + chatEndpoint) else {
            throw URLError(.badURL)
        }
        // Configure the request
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.addValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")

        // define body
        //TODO: maybe Fehler hier wegen {}
        let body: [String: Any] = [
            "model": model,
            "messages": [
                ["role": "user", "content": text]
            ],
            "temperature": 0
        ]
        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        
        let (data, response) = try await session.data(for: request)

        guard let http = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        guard (200..<300).contains(http.statusCode) else {
            let errorText = String(data: data, encoding: .utf8) ?? ""
            throw NSError(domain: "LLM", code: http.statusCode, userInfo: [NSLocalizedDescriptionKey: "HTTP \(http.statusCode): \(errorText.prefix(200))"])
        }

        // decode Response
        struct APIResponse: Decodable {
            let choices: [APIResponseChoice]
        }

        struct APIResponseChoice: Decodable {
            let message: APIResponseMessage
        }

        struct APIResponseMessage: Decodable {
            let content: String
        }


        let decoded = try JSONDecoder().decode(APIResponse.self, from: data)
        return decoded.choices.first?.message.content ?? "Keine Antwort erhalten."
    }
    
    func createList(goal: Goal) async throws -> [Tasks] {
        let prompt = """
        Erstelle eine Liste von 3 konkreten To-Do-Aufgaben, um das Ziel zu erreichen: "\(goal.name)".

        🔹 Die Aufgaben sollen **einfach und umsetzbar** sein.
        🔹 Die Aufgaben sollen **maximal 35 Zeichen** sein.
        🔹 Verwende **keine Aufzählungszeichen** oder Nummerierungen.
        🔹 Trenne die Aufgaben **nur durch Kommas**.
        🔹 Gib **nur die Aufgaben selbst** zurück, kein erklärender Text.
        🔹 Wenn das Ziel keinen Sinn macht, schreib dann nur  **"sinnlos"** zurück, sonst nichts.

        Beispiel 1:
        Ziel: Gesünder leben
        Antwort: Täglich 10 Minuten meditieren, 3 Liter Wasser trinken, 8 Stunden schlafen, 30 Minuten spazieren gehen
        Beispiel 2:
        Ziel: asdfask
        Antwort: sinnlos
        
        """

        let output: String = try await sendMessage(text: prompt)
        let sep_output = output
            .components(separatedBy: ",")              // Trenne an jedem Komma
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) } // Entferne Leerzeichen
            .filter { !$0.isEmpty }                    // Entferne leere Einträge

        var list: [Tasks] = []
        
        for task in sep_output {
            list.append(Tasks(name: task, isCompleted: false, priority: 0))
        }
        
        return list
    }
}
