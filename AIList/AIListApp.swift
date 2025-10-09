//
//  IntrocourseAppApp.swift
//  IntrocourseApp
//
//  Created by Leon Liang on 01/10/2025.
//

import SwiftUI

@main
struct AIListApp: App {
    var body: some Scene {
        WindowGroup {
            GoalsView()
                .modelContainer(SampleData.shared.modelContainer)
        }
    }
}
