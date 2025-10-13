import SwiftUI

/// Stateless SwiftUI cell displaying a goal with a circular completion toggle.
/// Used inside lists for a clean, minimal goal representation.
struct GoalListCell: View {
    var goal: Goal
    let isCompleted: Bool
    let onToggle: () -> Void

    var body: some View {
        HStack {
            // Toggle animation for Checkbox
            Button(action: onToggle) {
                Image(systemName: isCompleted ? "checkmark.circle.fill" : "circle")
            }
            .buttonStyle(.plain)
            Text(goal.name.isEmpty ? "Neues Ziel" : goal.name)
        }
    }
}

#Preview {
    GoalListCell(goal: SampleData.shared.goal, isCompleted: SampleData.shared.goal.isCompleted, onToggle: {})
}
