//
//  Goal.swift
//  AIList
//
//  Created by Ali Ötgün on 07.10.25.
//

import Foundation
import SwiftData

@Model
class Goal {
    var name: String
    var isCompleted: Bool = false
    
    @Relationship(deleteRule: .cascade, inverse: \Task.goal)
    var tasks: [Task]
    
    init(name: String) {
        self.name = name
        self.tasks = []
    }
    
    static let sampleData = [
        Goal(name: "Goal 1"),
        Goal(name: "Goal 2"),
        Goal(name: "Goal 3"),
        Goal(name: "Goal 4"),
        Goal(name: "Goal 5"),
    ]
    
    private func addTask(task: Task) {
        self.tasks.append(task)
    }
    private func addTasks(tasks: [Task]) {
        self.tasks.append(contentsOf: tasks)
    }
}
