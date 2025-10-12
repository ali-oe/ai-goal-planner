//
//  TaskListRow.swift
//  AIList
//
//  Created by Ali Ötgün on 09.10.25.
//

import SwiftUI

struct TaskListCell: View {
    @Bindable var task: Tasks
    var onCompleted: (() -> Void)?
    @Environment(\.logger) private var logger

    var body: some View {
        HStack {
            // Toggle animation for Checkbox
            Button {
                withAnimation {
                    let was = task.isCompleted
                    task.isCompleted.toggle()
                    logger.info("Checkbox for task \(task.name) toggled")
                    if !was && task.isCompleted { onCompleted?() }
                }
            } label: {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .imageScale(.large)
            }
            .buttonStyle(.plain)

            
            Text(task.name.isEmpty ? "Neue Aufgabe" : task.name)
        }
    }
}

#Preview {
    TaskListCell(task: SampleData.self.shared.task)
}
