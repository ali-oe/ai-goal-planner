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
    @Query(sort: \Goal.name) private var goals: [Goal]
    @Environment(\.modelContext) private var context
    @State private var showAddGoalSheet = false
    @State private var newGoal = Goal(name: "")
    @State private var trigger = 0
    
    var body: some View {
        NavigationStack {
            ZStack {
                List {
                    ForEach(goals) { goal in
                        NavigationLink(destination: GoalDetailView(goal: goal)) {
                            GoalListCell(goal: goal, onCompleted: {
                                trigger += 1
                            })
                        }
                    }
                    .onDelete { offsets in
                        for offset in offsets {
                            context.delete(goals[offset])
                        }
                    }
                }
            }
            .navigationTitle("Persönlichen Ziele")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddGoalSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
                
                ToolbarItem(placement: .topBarLeading) {
                    EditButton()
                }
            }
            .sheet(isPresented: $showAddGoalSheet) {
                AddGoalView(goal: newGoal)
            }
            .confettiCannon(trigger: $trigger)
        }
    }
}

#Preview {
    GoalsView()
        .modelContainer(SampleData.shared.modelContainer)
}
