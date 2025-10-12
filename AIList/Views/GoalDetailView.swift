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
    @Environment(Network.self) private var network
    @State private var newTask: Tasks?
    @State private var trigger: Int = 0
    @State private var showSinnlosAlert: Bool = false
    @State private var showAPIKeyAlert: Bool = false
    @Environment(\.logger) private var logger

    var body: some View {
        NavigationStack {
            VStack {
                // Display all tasks belonging to the goal
                List {
                    ForEach(goal.tasks) { task in
                        TaskListCell(task: task, onCompleted: {
                            trigger += 1
                        })
                    }
                    // Delete Goals
                    .onDelete { offsets in
                        for offset in offsets {
                            logger.info("Task \(goal.tasks[offset].name) deleted")
                            context.delete(goal.tasks[offset])
                        }
                    }
                }
                .toolbar {
                    // Add Task Button
                    ToolbarItem {
                        Button("Add task", systemImage: "plus", action: addTask)
                    }
                    // Edit Button
                    ToolbarItem(placement: .topBarLeading) {
                        EditButton()
                    }
                }
                // Show View when adding new task
                .sheet(item: $newTask) { task in
                    NavigationStack {
                        TaskDetail(task: task)
                    }
                }
                .confettiCannon(trigger: $trigger)
                // AI createTasks Button
                Button {
                    Task {
                        if network.apiKey.isEmpty {
                            logger.error("API Key fehlt – Tasks werden nicht generiert")
                            showAPIKeyAlert = true
                            return
                        }
                        do {
                            let generated = try await network.createList(goal: goal)
                            // Check for “sinnlos” case
                            if generated.first?.name == "sinnlos" {
                                showSinnlosAlert = true
                                return
                            }
                            appendGenerated(generated)
                        } catch {
                            // Wenn der Fehler dem "sinnlos"-Fall entspricht, zeige den Alert.
                            showSinnlosAlert = true
                            print("Network error:", error)
                        }
                    }
                } label: {
                    Label("Tasks kreieren", systemImage: "sparkles")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .padding()
                // Alert for meaningless goal
                .alert("Goal ist nicht sinnvoll", isPresented: $showSinnlosAlert) {
                    Button("OK", role: .cancel) {}
                }
                .alert("API-Key fehlt", isPresented: $showAPIKeyAlert) {
                    Button("OK", role: .cancel) {}
                }
            }
        }
        .navigationTitle(Text(goal.name))
    }
    
    // Adding Task to SwiftData and creating relationship
    private func addTask() {
        let newTask = Tasks(name: "", isCompleted: false, priority: 0, goal: goal)
        context.insert(newTask)
        self.newTask = newTask
        goal.tasks.append(newTask)
        logger.info("Task \(newTask.name) added to goal \(goal.name)")
    }
    private func appendGenerated(_ generated: [Tasks]) {
        // Save to SwiftData and attach to goal
        for t in generated {
            context.insert(t)
            goal.tasks.append(t)
        }
    }
}

#Preview {
    NavigationStack {
        GoalDetailView(goal: Goal.sampleData[2])
            .modelContainer(SampleData.shared.modelContainer)
    }
}
