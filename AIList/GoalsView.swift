//
//  GoalsView.swift
//  AIList
//
//  Created by Ali Ötgün on 07.10.25.
//

import SwiftUI

struct GoalsView: View {
    @State private var motivation: Int = 1
    @State private var goals: [Goal] = [Goal(description: "Goal 1"), Goal(description: "Goal 2"), Goal(description: "Goal 3")]
    @State private var showAddGoalSheet = false
    @State private var newGoalText = ""
    
    
    var body: some View {
        NavigationStack {
            
            VStack {
                Text("Meine persönlichen Ziele")
                    .font(.title)
                    .fontWeight(.semibold)
                
                List {
                    ForEach(goals) { goal in
                        Text(goal.description)
                    }
                    .onDelete { offsets in
                        goals.remove(atOffsets: offsets)
                    }
                }
                
                Button("aktuelle Motivation \(motivation)") {
                    motivation += 1
                }
                .padding()
            
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddGoalSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddGoalSheet) {
                AddGoalView(goals: $goals)
            }
            
        }
    }
}

#Preview {
    GoalsView()
}
