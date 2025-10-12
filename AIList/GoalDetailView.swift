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
    
    var body: some View {
        NavigationStack {
            VStack {
                List {
                    ForEach(goal.tasks) { task in
                        TaskListCell(task: task, onCompleted: {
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
                Button {
                    Task {
                        do {
                            let generated = try await network.createList(goal: goal)
                            // Prüfe auf "sinnlos"-Fall.
                            if generated.first?.name == "sinnlos" {
                                showSinnlosAlert = true
                                return
                            }

                            // Normale Verarbeitung: In SwiftData speichern & ans Goal hängen
                            for t in generated {
                                context.insert(t)
                                goal.tasks.append(t)
                            }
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
                .alert("Goal ist nicht sinnvoll", isPresented: $showSinnlosAlert) {
                    Button("OK", role: .cancel) {}
                }
            }
        }
        .navigationTitle(Text(goal.name))
    }
    
    private func addTask() {
        let newTask = Tasks(name: "", isCompleted: false, priority: 0, goal: goal)
        context.insert(newTask)
        self.newTask = newTask
        goal.tasks.append(newTask)
    }
}

#Preview {
    NavigationStack {
        GoalDetailView(goal: Goal.sampleData[2])
            .modelContainer(SampleData.shared.modelContainer)
    }
}
