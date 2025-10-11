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
    
    @Relationship(deleteRule: .cascade, inverse: \Tasks.goal)
    var tasks: [Tasks]
    
    init(name: String) {
        self.name = name
        self.tasks = []
    }
    
    static let sampleData = [
        Goal(name: "1.0 in Operations Research"),
        Goal(name: "Marathon laufen"),
        Goal(name: "Batzmann besteigen"),
        Goal(name: "100kg Bankdrücken"),
        Goal(name: "Gesünder leben"),
    ]
    
    private func addTask(task: Tasks) {
        self.tasks.append(task)
    }
    private func addTasks(tasks: [Tasks]) {
        self.tasks.append(contentsOf: tasks)
    }
}
