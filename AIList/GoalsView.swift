//
//  GoalsView.swift
//  AIList
//
//  Created by Ali Ötgün on 07.10.25.
//

import SwiftUI
import SwiftData

struct GoalsView: View {
    @State private var motivation: Int = 1
    @Query(sort: \Goal.name) private var goals: [Goal]
    @Environment(\.modelContext) private var context
    @State private var showAddGoalSheet = false
    @State private var newGoal = Goal(name: "")
    
    
    var body: some View {
        NavigationStack {
            VStack {
                List {
                    ForEach(goals) { goal in
                        NavigationLink(destination: GoalDetailView(goal: goal)) {
                            GoalListRow(goal: goal)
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
        }
    }
}

#Preview {
    GoalsView()
        .modelContainer(SampleData.shared.modelContainer)
}
