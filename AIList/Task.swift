//
//  Task.swift
//  AIList
//
//  Created by Ali Ötgün on 08.10.25.
//

import Foundation
import SwiftData

@Model
class Task {
    var name: String = ""
    var isCompleted: Bool = false
    var priority: Int = 0
    var goalID: Int
    
    init(name: String, isCompleted: Bool, priority: Int, goalID: Int) {
        self.name = name
        self.isCompleted = isCompleted
        self.priority = priority
        self.goalID = goalID
    }
    
    static let sampleData = [
        Task(name: "Task 1", isCompleted: false, priority: 0, goalID: 1),
        Task(name: "Task 2", isCompleted: false, priority: 0, goalID: 1),
        Task(name: "Task 3", isCompleted: false, priority: 0, goalID: 1),
        Task(name: "Task 4", isCompleted: false, priority: 0, goalID: 1),
        Task(name: "Task 5", isCompleted: false, priority: 0, goalID: 1),
        
    ]
}
