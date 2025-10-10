//
//  Network.swift
//  AIList
//
//  Created by Ali Ötgün on 10.10.25.
//

import Foundation

enum Secret {
    static let apiKey: String = ""
}

struct Network {
    private let baseURL: String = "https://gpu.aet.cit.tum.de"
    private let chatEndpoint: String = "/api/v1/chat/completions"
    private let model: String = "llama3.3:latest"
    private let apiKey: String = Secret.apiKey
    private let session = URLSession.shared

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
            throw NSError(domain: "LLM", code: http.statusCode,userInfo: [NSLocalizedDescriptionKey: "HTTP \(http.statusCode): \(errorText.prefix(200))"])
        }

        // decode Response
        struct APIResponse: Decodable {
            struct Choice: Decodable {
                struct Message: Decodable {
                    let content: String
                }
                let message: Message
            }
            let choices: [Choice]
        }

        let decoded = try JSONDecoder().decode(APIResponse.self, from: data)
        return decoded.choices.first?.message.content ?? "Keine Antwort erhalten."
    }
}
