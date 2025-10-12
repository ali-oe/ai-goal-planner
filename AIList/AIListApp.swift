//
//  IntrocourseAppApp.swift
//  IntrocourseApp
//
//  Created by Leon Liang on 01/10/2025.
//

import SwiftUI
import Observation

@main
struct AIListApp: App {
    let settingsManager = SettingsManager()
    
    var body: some Scene {
        WindowGroup {
            GoalsView()
                .modelContainer(for: [Goal.self, Tasks.self])
                .environment(settingsManager)
        }
    }
}
