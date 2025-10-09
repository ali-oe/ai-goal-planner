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
    var uid: UUID
    var name: String
    
    init(name: String) {
        self.uid = UUID()
        self.name = name
    }
    
    static let sampleData = [
        Goal(name: "Goal 1"),
        Goal(name: "Goal 2"),
        Goal(name: "Goal 3"),
        Goal(name: "Goal 4"),
        Goal(name: "Goal 5"),
    ]
}
