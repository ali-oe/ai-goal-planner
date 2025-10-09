//
//  GoalDetailView.swift
//  AIList
//
//  Created by Ali Ötgün on 08.10.25.
//

import SwiftUI


struct GoalDetailView: View {
    var goal: Goal
    @Environment(\.modelContext) private var context
    @State private var newTask: Task?

    
    var body: some View {
        NavigationStack {
            List {
                
            }
            .toolbar {
                ToolbarItem {
                    Button("Add task", systemImage: "plus", action: addTask) 
                }
            }
        }
        .navigationTitle(Text(goal.name))
    }
    
    
    
    
    //TODO: priority and goalID have to be adjusted
    private func addTask() {
        let newTask = Task(name: "", isCompleted: false, priority: 0, goalID: 1)
        context.insert(newTask)
        self.newTask = newTask
    }
}

#Preview {
    NavigationStack {
        GoalDetailView(goal: Goal(name: "goal"))
            .modelContainer(SampleData.shared.modelContainer)
    }
    
}
