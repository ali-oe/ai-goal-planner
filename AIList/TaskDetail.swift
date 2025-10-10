//
//  TaskDetail.swift
//  AIList
//
//  Created by Ali Ötgün on 09.10.25.
//

import SwiftUI

struct TaskDetail: View {
    @Bindable var task: Tasks
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    var body: some View {
        Form {
            TextField("Task", text: $task.name)
                .autocorrectionDisabled()
        }
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Abbrechen") {
                    context.delete(task)
                    dismiss()
                }
            }
            ToolbarItem(placement: .confirmationAction) {
                Button("Fertig") {
                    dismiss()
                }
            }
        }
        
        
    }
}

#Preview {
    TaskDetail(task: SampleData.shared.task)
        
}
