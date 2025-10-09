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
}
