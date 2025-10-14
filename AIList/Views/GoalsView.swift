import SwiftUI
import SwiftData
import ConfettiSwiftUI

/// Root view that lists all user goals.
/// Supports adding, deleting, filtering, navigating to goal details, and showing confetti upon completion.

struct GoalsView: View {
    @Query private var goals: [Goal]
    @Environment(\.modelContext) private var context
    @State private var showAddGoalSheet = false
    @State private var newGoal = Goal(name: "")
    @State private var trigger = 0
    @State private var showingSettings = false
    @Environment(SettingsManager.self) private var settings
    @Environment(\.logger) private var logger

    var body: some View {
        NavigationStack {
            ZStack {
                // Display current goals
                List {
                    ForEach(goals) { goal in
                        // Differentiate view between "Showing done goals" and "Hiding done goals"
                        if !settings.showDone {
                            if !goal.isCompleted {
                                GoalRowLink(goal: goal, trigger: $trigger)
                            }
                        } else {
                            GoalRowLink(goal: goal, trigger: $trigger)
                        }
                    }
                    // Option to delete Goal
                    .onDelete { offsets in
                        for offset in offsets {
                            context.delete(goals[offset])
                        }
                    }
                }
            }
            .navigationTitle("Persönlichen Ziele")
            .toolbar {
                // Adding new Goal
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddGoalSheet = true
                        logger.info("Clicked on add goal")
                    } label: {
                        Image(systemName: "plus")
                    }
                }
                // Clicking on Settings for "Display done goals or not" Option
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        showingSettings = true
                        logger.info("Clicked on settings")
                    } label: {
                        Label("Settings", systemImage: "gear")
                    }
                }
            }
            // Display Different Views whenever the Buttons are clicked
            .sheet(isPresented: $showAddGoalSheet) {
                AddGoalView(goal: newGoal)
            }
            .sheet(isPresented: $showingSettings) {
                SettingsManagerView(settingsManager: settings)
            }
            .confettiCannon(trigger: $trigger)
        }
    }
}

private struct GoalRowLink: View {
    @Bindable var goal: Goal
    @Binding var trigger: Int

    var body: some View {
        NavigationLink(destination: GoalDetailView(goal: goal)) {
            GoalListCell(goal: goal, isCompleted: goal.isCompleted, onToggle: {
                withAnimation {
                    let was = goal.isCompleted
                    goal.isCompleted.toggle()
                    if !was && goal.isCompleted {
                        trigger += 1
                    }
                }
            })
        }
    }
}

#Preview {
    GoalsView()
        .modelContainer(SampleData.shared.modelContainer)
        .environment(SettingsManager())
}
