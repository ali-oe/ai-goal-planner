//
//  SampleData.swift
//  AIList
//
//  Created by Ali Ötgün on 09.10.25.
//

import Foundation
import SwiftData

@MainActor
class SampleData {
    static let shared = SampleData()
    
    let modelContainer: ModelContainer
    
    var context: ModelContext {
        modelContainer.mainContext
    }
    
    var goal: Goal {
        Goal.sampleData.first!
    }
    var task: Task {
        Task.sampleData.first!
    }
    
    private init() {
        let schema = Schema([
            Goal.self,
            Task.self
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
        for task in Task.sampleData {
            context.insert(task)
        }
    }
}
