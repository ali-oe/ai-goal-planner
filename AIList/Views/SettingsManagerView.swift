//
//  SettingsManagerView.swift
//  AIList
//
//  Created by Ali Ötgün on 12.10.25.
//

import SwiftUI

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
