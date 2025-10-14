import SwiftUI

/// Inline editor for a task.
/// Allows users to modify the task name or cancel creation safely without leaving orphaned data.

struct TaskDetail: View {
    @Bindable var task: Tasks
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    @Environment(\.logger) private var logger

    var body: some View {
        // Form for adding new task
        Form {
            TextField("Task", text: $task.name)
                .autocorrectionDisabled()
        }
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                // Cancellation Button when creating task
                Button("Abbrechen") {
                    guard let goal = task.goal else {
                        return
                    }

                    if let index = goal.tasks.firstIndex(where: { $0.id == task.id }) {
                        goal.tasks.remove(at: index)
                    }
                    context.delete(task)
                    logger.info("Cancelled adding new Task")
                    dismiss()
                }
            }
            // Confirm Button
            ToolbarItem(placement: .confirmationAction) {
                Button("Fertig") {
                    logger.info("Confirmed new Task")
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    TaskDetail(task: SampleData.shared.task)
}
