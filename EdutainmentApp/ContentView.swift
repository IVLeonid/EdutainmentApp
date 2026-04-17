//
//  ContentView.swift
//  EdutainmentApp
//
//  Created by Леонід Іванов on 17.04.2026.
//

import SwiftUI

struct Settings: View {
    @State private var upperNumberLimit = 12
    @State private var countOfQuestions = [5, 10, 20]
    @State private var selectedCountOfQuestions: Int = 5
    
    var startGame: (Int, Int) -> Void
    
    var body: some View {
        Spacer()
        
        Stepper("Choose upper limit: \(upperNumberLimit)", value: $upperNumberLimit, in: 2...12)
        
        Picker("Count of questions:", selection: $selectedCountOfQuestions) {
            
            ForEach(countOfQuestions, id: \.self) { option in
                Text("\(option) questions")
            }
        }
        .pickerStyle(.segmented)
        .padding()
        
        Spacer()
        
        Button("Start Game") {
            startGame(upperNumberLimit, selectedCountOfQuestions)
        }
    }
    
}

struct GameView: View {
                                                       
    var body: some View {
        
    }
}

struct ContentView: View {
    var body: some View {
        VStack {
            
        }
    }
}

#Preview {
    ContentView()
}
