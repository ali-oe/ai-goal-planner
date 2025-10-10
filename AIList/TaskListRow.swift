//
//  TaskListRow.swift
//  AIList
//
//  Created by Ali Ötgün on 09.10.25.
//

import SwiftUI

struct TaskListRow: View {
    @Bindable var task: Tasks
    var onCompleted: (() -> Void)?

    var body: some View {
        HStack {
            Button {
                withAnimation {
                    let was = task.isCompleted
                    task.isCompleted.toggle()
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
    TaskListRow(task: SampleData.self.shared.task)
}
