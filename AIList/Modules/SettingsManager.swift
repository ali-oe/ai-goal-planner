import Foundation
import SwiftUI
import Observation

// Class to choose between "see already done goals" or "hide already done goals"
@Observable
class SettingsManager {
    var showDone = true
}

// View for settings
struct SettingsManagerView: View {
    @Environment(\.dismiss) private var dismiss
    @Bindable var settingsManager: SettingsManager

    var body: some View {
        Form {
            Toggle("Show Done", isOn: $settingsManager.showDone)
            Button("Close") {
                dismiss()
            }
        }
    }
}
#Preview {
    SettingsManagerView(settingsManager: SettingsManager())
}
