//
//  AddGoalView.swift
//  AIList
//
//  Created by Ali Ötgün on 08.10.25.
//

import SwiftUI

struct AddGoalView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var goals: [Goal]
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
                        goals.append(Goal(description: text))
                        dismiss()
                    }
                }
            }
        }
    }
    
}

#Preview {
    AddGoalView(goals: .constant([Goal(description: "Demo")]))
}
