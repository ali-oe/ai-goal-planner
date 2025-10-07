//
//  GoalsView.swift
//  AIList
//
//  Created by Ali Ötgün on 07.10.25.
//

import SwiftUI

struct GoalsView: View {
    @State private var motivation: Int = 1
    var list: [String] = ["Goal 1", "Goal 2", "Goal 3"]
    var body: some View {
        VStack {
            Text("Meine persönlichen Ziele")
                .font(.title)
                .fontWeight(.semibold)
            List(list, id: \.self) {
                goal in Text(goal)
            }
            .padding()
            
            
            Button("aktuelle Motivation \(motivation)") {
                motivation += 1
            }
            
        }
    }
}

#Preview {
    GoalsView()
}
