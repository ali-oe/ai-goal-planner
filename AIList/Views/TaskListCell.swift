import SwiftUI

/// Presentational SwiftUI cell displaying a single task with a circular checkbox.
/// Stateless; completion logic is handled by the parent view.
struct TaskListCell: View {
    var task: Tasks
    let isCompleted: Bool
    let onToggle: () -> Void

    var body: some View {
        HStack {
            // Toggle animation for Checkbox
            Button(action: onToggle) {
                Image(systemName: isCompleted ? "checkmark.circle.fill" : "circle")
            }
            .buttonStyle(.plain)
            Text(task.name.isEmpty ? "Neue Aufgabe" : task.name)
        }
    }
}

#Preview {
    TaskListCell(task: SampleData.self.shared.task, isCompleted: SampleData.self.shared.task.isCompleted, onToggle: {
    })
}
