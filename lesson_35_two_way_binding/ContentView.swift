//
//  ContentView.swift
//  lesson_35_two_way_binding
//
//  Created by Mohammed on 25/12/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var counter = 0
    var body: some View {
        VStack {
           Text("press count:\(counter)")
                .font(.system(size: 28,weight: .regular))
            
            Button ("press me"){
                counter = counter + 1
            }
            .buttonStyle(.borderedProminent)
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
