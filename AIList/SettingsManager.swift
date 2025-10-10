
import Foundation
import SwiftUI
import Observation

@Observable
class SettingsManager {
    var showDone = true
}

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
