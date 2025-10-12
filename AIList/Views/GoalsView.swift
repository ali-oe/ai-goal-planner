//
//  GoalsView.swift
//  AIList
//
//  Created by Ali Ötgün on 07.10.25.
//

import SwiftUI
import SwiftData
import ConfettiSwiftUI

struct GoalsView: View {
    @State private var motivation: Int = 1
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
                                // When taping on Goal -> GoalDetailView
                                // Otherwise normal Goal displayed via GoalListCell with Call-back Function for Confetti Animation
                                NavigationLink(destination: GoalDetailView(goal: goal)) {
                                    GoalListCell(goal: goal, onCompleted: {
                                        trigger += 1
                                    })
                                }
                            }
                        } else {
                            NavigationLink(destination: GoalDetailView(goal: goal)) {
                                GoalListCell(goal: goal, onCompleted: {
                                    trigger += 1
                                })
                            }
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

#Preview {
    GoalsView()
        .modelContainer(SampleData.shared.modelContainer)
        .environment(SettingsManager())
}
