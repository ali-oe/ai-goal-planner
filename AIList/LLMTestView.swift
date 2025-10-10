//
//  LLMTestView.swift
//  AIList
//
//  Created by Ali Ötgün on 10.10.25.
//

import SwiftUI
import Swift

struct LLMTestView: View {
    @State private var input = ""
    @State private var output = ""
    let llm = Network()

    var body: some View {
        VStack {
            Text(output)
            HStack {
                TextField("Nachricht...", text: $input)
                    .textFieldStyle(.roundedBorder)
                Button("Send") {
                    output = "Sende…"
                }
            }
        }
        // Wenn sich `output` ändert oder View erscheint, mach den Call:
        .task(id: output) {
            guard output == "Sende…" else {
                return
            }
            do {
                output = try await llm.sendMessage(text: input)
            } catch {
                output = "Fehler: \(error.localizedDescription)"
            }
        }
    }
}

#Preview {
    LLMTestView()
}
