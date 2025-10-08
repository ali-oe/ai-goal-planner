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
        VStack {
            NavigationStack {
                Text("aktuelles")
            }            
        }
    }
}

#Preview {
    GoalDetailView(goal: Goal(name: "goal"))
}
