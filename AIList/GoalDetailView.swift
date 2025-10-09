//
//  GoalDetailView.swift
//  AIList
//
//  Created by Ali Ötgün on 08.10.25.
//

import SwiftUI
import SwiftData
import ConfettiSwiftUI


struct GoalDetailView: View {
    @Bindable var goal: Goal
    @Environment(\.modelContext) private var context
    @State private var newTask: Task?
    @State private var trigger: Int = 0

    
    var body: some View {
        NavigationStack {
            List {
                ForEach(goal.tasks) { task in
                    TaskListRow(task: task, onCompleted: {
                        trigger += 1
                    })
                }
                .onDelete { offsets in
                    for offset in offsets {
                        context.delete(goal.tasks[offset])
                    }
                }
            }

            .toolbar {
                ToolbarItem {
                    Button("Add task", systemImage: "plus", action: addTask)
                }
                ToolbarItem(placement: .topBarLeading) {
                    EditButton()
                }
            }
            .sheet(item: $newTask) { task in
                NavigationStack {
                    TaskDetail(task: task)
                }
            }
            .confettiCannon(trigger: $trigger)
        }
        .navigationTitle(Text(goal.name))
    }
    
    //TODO: priority have to be adjusted
    private func addTask() {
        let newTask = Task(name: "", isCompleted: false, priority: 0, goal: goal)
        context.insert(newTask)
        self.newTask = newTask
        goal.tasks.append(newTask)
    }
}

#Preview {
    NavigationStack {
        GoalDetailView(goal: SampleData.shared.goal)
            .modelContainer(SampleData.shared.modelContainer)
    }
}
