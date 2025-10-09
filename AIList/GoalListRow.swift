//
//  GoalListRow.swift
//  AIList
//
//  Created by Ali Ötgün on 09.10.25.
//

import SwiftUI

struct GoalListRow: View {
    @Bindable var goal: Goal
    var onCompleted: (() -> Void)?

    var body: some View {
        HStack {
            Button {
                withAnimation {
                    let was = goal.isCompleted
                    goal.isCompleted.toggle()
                    if !was && goal.isCompleted { onCompleted?() }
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
