//
//  GoalDetailView.swift
//  AIList
//
//  Created by Ali Ötgün on 08.10.25.
//

import SwiftUI
import SwiftData


struct GoalDetailView: View {
    @Bindable var goal: Goal
    @Environment(\.modelContext) private var context
    
    
    @State private var newTask: Task?

    
    var body: some View {
        NavigationStack {
            List {
                ForEach(goal.tasks) { task in
                    HStack {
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
            }
            .sheet(item: $newTask) { task in
                NavigationStack {
                    TaskDetail(task: task)
                }
            }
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
