//
//  IntrocourseAppApp.swift
//  IntrocourseApp
//
//  Created by Leon Liang on 01/10/2025.
//

import SwiftUI
import Observation
import os

private struct LoggerEnvironmentKey: EnvironmentKey {
    static let defaultValue = Logger(
        subsystem: Bundle.main.bundleIdentifier ?? "de.tum.cit.ase.ios25.AIList",
        category: "default"
    )
}

extension EnvironmentValues {
    var logger: Logger {
        get { self[LoggerEnvironmentKey.self] }
        set { self[LoggerEnvironmentKey.self] = newValue }
    }
}

@main
struct AIListApp: App {
    private let settingsManager = SettingsManager()
    private let appLogger = Logger(
        subsystem: Bundle.main.bundleIdentifier ?? "de.tum.cit.ase.ios25.AIList",
        category: "main"
    )
    @State private var network = Network(apiKey: "REDACTED")
    
    var body: some Scene {
        WindowGroup {
            GoalsView()
                .modelContainer(for: [Goal.self, Tasks.self])
                .environment(settingsManager)
                .environment(network)
                .environment(\.logger, appLogger)
        }
    }
}
