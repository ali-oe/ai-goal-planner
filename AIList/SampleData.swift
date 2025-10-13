import Foundation
import SwiftData

/// In-memory SwiftData container used for previews and testing.
/// Automatically seeds example goals and tasks.

@MainActor
class SampleData {
    static let shared = SampleData()
    
    let modelContainer: ModelContainer
    
    var context: ModelContext {
        modelContainer.mainContext
    }
    
    var goal: Goal {
        Goal.sampleData[0]
    }
    var task: Tasks {
        Tasks.sampleData[0]
    }
    
    private init() {
        let schema = Schema([
            Goal.self,
            Tasks.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
        
        do {
            modelContainer = try ModelContainer(for: schema, configurations: [modelConfiguration])
            insertSampleData()
            
            try context.save()
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }
    private func insertSampleData() {
        for goal in Goal.sampleData {
            context.insert(goal)
        }
        for task in Tasks.sampleData {
            context.insert(task)
        }
    }
}
