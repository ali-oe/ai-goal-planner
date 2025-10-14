import SwiftUI
import SwiftData

/// Modal form for creating a new goal.
/// Allows users to input a goal name and save it to SwiftData.

struct AddGoalView: View {
    @Environment(\.dismiss) private var dismiss
    @Bindable var goal: Goal
    @Environment(\.modelContext) private var context
    @State private var text: String = ""
    @Environment(\.logger) private var logger

    var body: some View {
        NavigationStack {
            // Form to add new Goal
            Form {
                Section("Neues Ziel") {
                    TextField("z. B. Marathon laufen", text: $text)
                        .textInputAutocapitalization(.sentences)
                }
            }
            .navigationTitle("Ziel hinzufügen")
            .toolbar {
                // Cancel Button for adding Goal View
                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen") {
                        logger.info("Adding goal \(text) cancelled")
                        dismiss()
                    }
                }
                // Confirm Button to add Goal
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
