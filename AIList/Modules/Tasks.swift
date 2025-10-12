//
//  Task.swift
//  AIList
//
//  Created by Ali Ötgün on 08.10.25.
//

import Foundation
import SwiftData

@Model
class Tasks {
    var name: String = ""
    var isCompleted: Bool = false
    var priority: Int = 0
    @Relationship var goal: Goal?
    
    init(name: String, isCompleted: Bool, priority: Int, goal: Goal? = nil) {
        self.name = name
        self.isCompleted = isCompleted
        self.priority = priority
        self.goal = goal
    }
    
    static let sampleData = [
        Tasks(name: "Task 1", isCompleted: false, priority: 0, goal: Goal.sampleData[0]),
        Tasks(name: "Task 2", isCompleted: false, priority: 0, goal: Goal.sampleData[0]),
        Tasks(name: "Task 3", isCompleted: false, priority: 0, goal: Goal.sampleData[1]),
        Tasks(name: "Task 4", isCompleted: false, priority: 0, goal: Goal.sampleData[1]),
        Tasks(name: "Task 5", isCompleted: false, priority: 0, goal: Goal.sampleData[2]),
    ]
}
