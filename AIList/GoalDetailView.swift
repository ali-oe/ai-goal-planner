//
//  GoalDetailView.swift
//  AIList
//
//  Created by Ali Ötgün on 08.10.25.
//

import SwiftUI


struct GoalDetailView: View {
    var goal: Goal
    
    var body: some View {
        NavigationStack {
        }
        .navigationTitle(Text(goal.name))
    }
}

#Preview {
    NavigationStack {
        GoalDetailView(goal: Goal(name: "goal"))
            .modelContainer(SampleData.shared.modelContainer)
    }
}
