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
    
    init(name: String, isCompleted: Bool, priority: Int) {
        self.name = name
        self.isCompleted = isCompleted
        self.priority = priority
    }
}
