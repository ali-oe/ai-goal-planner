import SwiftUI

struct GoalListCell: View {
    var goal: Goal


    var body: some View {
        HStack {
            /// Toggle animation for Checkbox
            Button {
                withAnimation {
                    goal.isCompleted.toggle()
                }
            } label: {
                Image(systemName: goal.isCompleted ? "checkmark.circle.fill" : "circle")
                    .imageScale(.large)
            }
            .buttonStyle(.plain)

            
            Text(goal.name.isEmpty ? "Neues Ziel" : goal.name)
        }
    }
}

#Preview {
    GoalListCell(goal: SampleData.shared.goal)
}
