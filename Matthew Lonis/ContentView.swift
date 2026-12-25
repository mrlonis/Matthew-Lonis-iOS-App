//
//  ContentView.swift
//  Matthew Lonis
//
//  Created by Matthew Lonis on 2/1/20.
//  Copyright © 2020 Matthew Lonis. All rights reserved.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("First", systemImage: "circle.fill") {
                HomeView()
            }
            Tab("Second", systemImage: "square.fill") {
                Text("Second View")
                    .font(.title)
            }
        }
    }
}

#Preview {
    ContentView()
}
