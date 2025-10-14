import SwiftUI
import SwiftData
import ConfettiSwiftUI

/// Displays and manages a single goal.
/// Shows all related tasks, supports editing, deletion, and AI-based task generation.
/// Includes confetti animation when tasks or goals are completed.

struct GoalDetailView: View {
    @Bindable var goal: Goal
    @Environment(\.modelContext) private var context
    @Environment(Network.self) private var network
    @State private var newTask: Tasks?
    @State private var trigger: Int = 0
    @State private var showAlert: Bool = false
    @State private var errorMessage = ""
    @State private var isLoading = false
    @Environment(\.logger) private var logger

    var body: some View {
        NavigationStack {
            VStack {
                // Display all tasks belonging to the goal
                List {
                    ForEach(goal.tasks) { task in
                        TaskListCell(task: task, isCompleted: task.isCompleted, onToggle: {
                            withAnimation {
                                let was = task.isCompleted
                                task.isCompleted.toggle()
                                if !was && task.isCompleted {
                                    trigger += 1
                                }
                            }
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
                    // Add Task Button to add new task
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
                    Task { await createTasksTapped() }
                } label: {
                    Label("Tasks kreieren", systemImage: "sparkles")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .padding()
                // Alert for meaningless goal, errorMessage is different based on the case
                .alert(errorMessage, isPresented: $showAlert) {
                    Button("OK", role: .cancel) {}
                }
            }
            .overlay { loadingOverlay }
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
    
    // Create Tasks based on Network output and error handling
    @MainActor
    private func createTasksTapped() async {
        isLoading = true
        if network.apiKey.isEmpty {
            logger.error("API Key fehlt – Tasks werden nicht generiert")
            errorMessage = "API Key fehlt"
            showAlert = true
            isLoading = false
            return
        }
        do {
            // Network method puts "sinnlos" as first String if the goal does not make sense
            let generated = try await network.createList(goal: goal)
            if generated.first?.name == "sinnlos" {
                errorMessage = "Goal ist nicht sinnvoll"
                showAlert = true
                isLoading = false
                return
            }
            appendGenerated(generated)
            isLoading = false
        } catch {
            showAlert = true
            errorMessage = "Netzwerk Fehler"
            print("Network error:", error)
            isLoading = false
        }
    }
    
    // Loading screen for API Request to be processed
    @ViewBuilder
    private var loadingOverlay: some View {
        if isLoading {
            ZStack {
                VStack {
                    ProgressView("Wird erstellt…")
                        .progressViewStyle(.circular)
                    Text("Bitte warten")
                }
                .padding()
            }
        }
    }
}

#Preview {
    NavigationStack {
        GoalDetailView(goal: Goal.sampleData[2])
            .modelContainer(SampleData.shared.modelContainer)
    }
}
