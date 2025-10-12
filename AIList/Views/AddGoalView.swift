//
//  AddGoalView.swift
//  AIList
//
//  Created by Ali Ötgün on 08.10.25.
//

import SwiftUI
import SwiftData

struct AddGoalView: View {
    @Environment(\.dismiss) private var dismiss
    @Bindable var goal: Goal
    @Environment(\.modelContext) private var context
    @State private var text: String = ""
    @Environment(\.logger) private var logger

    var body: some View {
        NavigationStack {
            // Form um neues Ziel einzugeben
            Form {
                Section("Neues Ziel") {
                    TextField("z. B. Marathon laufen", text: $text)
                        .textInputAutocapitalization(.sentences)
                }
            }
            .navigationTitle("Ziel hinzufügen")
            .toolbar {
                // Cancel Button
                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen") {
                        logger.info("Adding goal \(text) cancelled")
                        dismiss()
                    }
                }
                // Confirm Button
                ToolbarItem(placement: .confirmationAction) {
                    Button("Hinzufügen") {
                        context.insert(Goal(name: text))
                        logger.info("Goal \(text) added")
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    AddGoalView(goal: SampleData.shared.goal)
}
