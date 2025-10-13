import SwiftUI
import Observation
import os


/// Custom environment key exposing a shared os.Logger instance across the SwiftUI hierarchy.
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

/// Main entry point of the AIList app.
/// Initializes model containers, injects shared dependencies, and launches the GoalsView.
@main
struct AIListApp: App {
    private let settingsManager = SettingsManager()
    private let appLogger = Logger(
        subsystem: Bundle.main.bundleIdentifier ?? "de.tum.cit.ase.ios25.AIList",
        category: "main"
    )
    @State private var network = Network(apiKey: "")
    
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
