import Foundation
import Observation

/// Observable networking class that interacts with the LLM API.
/// Sends prompts, parses responses, and generates task lists for given goals.
@Observable
class Network {
    private let baseURL: String = "https://gpu.aet.cit.tum.de"
    private let chatEndpoint: String = "/api/v1/chat/completions"
    private let model: String = "llama3.3:latest"
    let apiKey: String
    private let session = URLSession.shared

    init(apiKey: String) {
        self.apiKey = apiKey
    }

    func sendMessage(text: String) async throws -> String {
        // Combine baseURL with endpoint
        guard let url = URL(string: baseURL + chatEndpoint) else {
            throw NetworkError.badURL
        }
        // Configure the request
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.addValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")

        //define body
        let body: [String: Any] = [
            "model": model,
            "messages": [
                ["role": "user", "content": text]
            ],
            "temperature": 0
        ]
        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        do {
            let (data, response) = try await session.data(for: request)

            guard let http = response as? HTTPURLResponse else {
                throw NetworkError.badServerResponse
            }

            guard (200..<300).contains(http.statusCode) else {
                let errorText = String(data: data, encoding: .utf8) ?? ""
                throw NetworkError.httpError(http.statusCode, String(errorText.prefix(200)))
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

            let decoded: APIResponse
            do {
                decoded = try JSONDecoder().decode(APIResponse.self, from: data)
            } catch {
                throw NetworkError.decodingError(error)
            }
            
            if let content = decoded.choices.first?.message.content.trimmingCharacters(in: .whitespacesAndNewlines),
               !content.isEmpty {
                return content
            } else {
                throw NetworkError.badServerResponse
            }
        } catch {
            throw NetworkError.unknown(error)
        }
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
        Antwort: Täglich 10 Minuten meditieren, 3 Liter Wasser trinken, 8 Stunden schlafen
        Beispiel 2:
        Ziel: asdfask
        Antwort: sinnlos
        
        """

        let output: String = try await sendMessage(text: prompt)
        let trimmed = output.trimmingCharacters(in: .whitespacesAndNewlines)
        
        let sep_output = trimmed
            .components(separatedBy: ",")              // Separate at each comma
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) } // Remove spaces
            .filter { !$0.isEmpty }                    // Remove empty
        
        guard !sep_output.isEmpty else {
            throw NetworkError.badServerResponse
        }

        var list: [Tasks] = []
        
        for task in sep_output {
            list.append(Tasks(name: task, isCompleted: false, priority: 0))
        }
        
        return list
    }
}
/// Error enumeration for handling network and decoding issues.
/// Provides user-friendly localized messages for each error case.
enum NetworkError: LocalizedError {
    case badURL
    case badServerResponse
    case httpError(Int, String)
    case decodingError(Error)
    case unknown(Error)

    var userMessage: String {
        switch self {
        case .badURL:
            return "Die URL ist ungültig."
        case .badServerResponse:
            return "Ungültige Serverantwort erhalten."
        case let .httpError(statusCode, message):
            return "HTTP Fehler \(statusCode): \(message)"
        case .decodingError:
            return "Fehler beim Verarbeiten der Antwort."
        case .unknown:
            return "Unbekannter Fehler ist aufgetreten."
        }
    }

    var errorDescription: String? { userMessage }
}
