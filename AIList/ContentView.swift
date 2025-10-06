//
//  ContentView.swift
//  IntrocourseApp
//
//  Created by Leon Liang on 01/10/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Persönliche TODO-Liste")
            List {
                Text("Erstes TODO")
                Text("Zweites TODO")
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
