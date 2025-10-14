

import SwiftUI

/// Simple settings screen providing a toggle to show or hide completed goals.
/// Includes a button to close the sheet.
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
