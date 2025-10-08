//
//  Task.swift
//  AIList
//
//  Created by Ali Ötgün on 08.10.25.
//

import Foundation

struct Task: Identifiable {
    let id = UUID()
    var description: String = ""
    var isCompleted: Bool = false
    var priority: Int = 0
}
