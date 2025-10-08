//
//  Goal.swift
//  AIList
//
//  Created by Ali Ötgün on 07.10.25.
//

import Foundation

struct Goal: Identifiable {
    let id = UUID()
    let description: String
    var tasks: [String] = []
}
