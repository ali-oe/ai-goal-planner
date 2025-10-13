import SwiftUI

struct TaskListCell: View {
    var task: Tasks

    var body: some View {
        HStack {
            /// Toggle animation for Checkbox
            Button {
                withAnimation {
                    task.isCompleted.toggle()
                }
            } label: {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .imageScale(.large)
            }
            .buttonStyle(.plain)

            
            Text(task.name.isEmpty ? "Neue Aufgabe" : task.name)
        }
    }
}

#Preview {
    TaskListCell(task: SampleData.self.shared.task)
}
