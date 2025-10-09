//
//  TaskDetail.swift
//  AIList
//
//  Created by Ali Ötgün on 09.10.25.
//

import SwiftUI

struct TaskDetail: View {
    @Bindable var task: Task
    var body: some View {
        Form {
            TextField("Task", text: $task.name)
                .autocorrectionDisabled()
        }
    }
}

#Preview {
    TaskDetail(task: SampleData.shared.task)
}
