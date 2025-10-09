//
//  GoalListRow.swift
//  AIList
//
//  Created by Ali Ötgün on 09.10.25.
//

import SwiftUI

struct GoalListRow: View {
    @Bindable var goal: Goal
    var body: some View {
        HStack {
            Button {
                withAnimation {
                    goal.isCompleted.toggle()
                }
            } label: {
                Image(systemName: goal.isCompleted ? "checkmark.circle.fill" : "circle")
                    .imageScale(.large)
            }
            .buttonStyle(.plain)

            
            Text(goal.name.isEmpty ? "Neues Ziel" : goal.name)
        }
    }
}

#Preview {
    GoalListRow(goal: SampleData.shared.goal)
}
