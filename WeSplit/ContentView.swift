//
//  ContentView.swift
//  WeSplit
//
//  Created by Rishabh Kumar on 02/01/26.
//

import SwiftUI

struct ContentView: View {
    @State private var tapCount = 0
    @State private var userName = ""
    private var students = ["Harry", "Ron", "Hermione", "Neville", "Draco"]
    @State private var currentStudent  = "Harry"
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Text("Hello, World")
                }
                Section {
                    Text("Hello, World")
                    Text("Hello, World")
                }
                Button("Tap Count: \(tapCount)") {
                    tapCount += 1
                }
                Section {
                    TextField("Enter your name", text: $userName)
                    Text("Your name is \(userName)")
                }
                Section {
                    ForEach(0..<5) { number in
                        Text("Row \(number)")
                    }
                }
                Picker("Select your student", selection: $currentStudent) {
                    ForEach(students, id: \.self) {
                        Text($0)
                    }
                }
            }
            .navigationTitle("SwiftUI")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ContentView()
}
