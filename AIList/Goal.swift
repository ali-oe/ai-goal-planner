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
    
    init(name: String) {
        self.name = name
    }
}
