import Foundation
import SwiftUI
import Observation

/// Observable class managing simple user preferences, such as showing or hiding completed goals.
/// Shared through SwiftUI’s environment.
@Observable
class SettingsManager {
    var showDone = true
}
