import SwiftUI

struct TaskListCell: View {
    var task: Tasks
    let isCompleted: Bool
    let onToggle: () -> Void

    var body: some View {
        HStack {
            /// Toggle animation for Checkbox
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
