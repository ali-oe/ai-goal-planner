//
//  TaskListView.swift
//  AIList
//
//  Created by Ali Ötgün on 08.10.25.
//

import SwiftUI
import SwiftData

struct TaskListView: View {
    @Query private var goals: [Goal]
    
    var body: some View {
        NavigationStack {
            VStack {
                List(goals) { goal in
                    Text(goal.name)
                }
            }
            .navigationTitle("Tasks")
        }
    }
}

#Preview {
    TaskListView()
        .modelContainer(SampleData.shared.modelContainer)
}
