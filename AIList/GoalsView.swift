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
    
    var body: some View {
        NavigationStack {
            Text("Meine persönlichen Ziele")
                .font(.title)
                .fontWeight(.semibold)
            ZStack {
                List(goals, id: \.description) { goal in
                    Text(goal.description)
                }
                VStack {
                    Spacer()
                    Button("aktuelle Motivation \(motivation)") {
                        motivation += 1
                    }
                }
            }
        }
    }
}

#Preview {
    GoalsView()
}
