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
    let numberLimit = 10
    let questionsCount: Int = 10
    
    @State private var num1 = 0
    @State private var num2 = 0
    
    @State private var answer = ""
    @State private var score = 0
    
    
    var body: some View {
        VStack {
            
            VStack {
                Text("Score \(score)")
                    .font(.system(size: 17, weight: .bold))
            }
            
            Spacer()
            Spacer()
            Spacer()

            VStack {
                HStack {
                    Text("\(num1)")
                        .font(.system(size: 60, weight: .bold))
                        .frame(width: 80, height: 80)
                        .background(.yellow.opacity(0.6))
                    Text("X")
                        .font(.system(size: 20, weight: .bold))
                        .frame(width: 80, height: 80)
                        .background(.green.opacity(0.4))
                    
                    Text("\(num2)")
                        .font(.system(size: 60, weight: .bold))
                        .frame(width: 80, height: 80)
                        .background(.blue.opacity(0.4))
                }
            }
            
            Spacer()
            
            VStack {
                TextField("", text: $answer)
                    .font(.system(size: 60, weight: .bold))
                    .keyboardType(.numberPad)
            }
            .frame(width: 80, height: 80)
            .background(.orange.opacity(0.8))
            
            Spacer()
            Spacer()
        }
    }
    
    func generateQuestion() {
        num1 = Int.random(in: 2...numberLimit)
        num2 = Int.random(in: 2...numberLimit)
    }
}

struct ContentView: View {
    @State private var stateOfGame = false
    
    var body: some View {
        VStack {
            GameView()
        }
    }
}

#Preview {
    ContentView()
}
