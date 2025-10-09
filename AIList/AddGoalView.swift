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

    var body: some View {
        NavigationStack {
            Form {
                Section("Neues Ziel") {
                    TextField("z. B. Marathon laufen", text: $text)
                        .textInputAutocapitalization(.sentences)
                }
            }
            .navigationTitle("Ziel hinzufügen")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Hinzufügen") {
                        context.insert(Goal(name: text))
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
