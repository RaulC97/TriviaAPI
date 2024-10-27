//
//  ContentView.swift
//  TriviaGame
//
//  Created by Raul Chavez on 10/23/24.
//

import SwiftUI

struct ContentView: View {
    // All are test for when I implement the Trivia api
    @State private var inputText: String = ""
    
    @State private var selectedCategory: String = "Any Category"
    private let categories = ["Any Category","Science", "History", "Geography", "Entertainment"]
    
    @State private var selectedType: String = "Any Type"
    private let types = ["Any type","Mulitple choice", "True/False"]
    
    @State private var selectedDuration: String = "30 seconds"
    private let durations = [30, 60, 90, 120]
    
    
    private let difficulties = ["Any Difficulty", "Easy", "Medium", "Hard"]
    
    @State private var selectedDifficulty: String = "Easy"
    
    @State private var selectedDifficultyIndex: Double = 0 // New state for slider index

    
    var body: some View {
        
        NavigationStack{
            Form {
                Section{
                    TextField("Number of questions", text: $inputText)
                    HStack {
                        Text("Select Category")
                        Spacer()
                        Menu {
                            ForEach(categories, id: \.self) { category in
                                Button(action: {
                                    selectedCategory = category
                                }) {
                                    Text(category)
                                }
                            }
                        } label: {
                            Text(selectedCategory)
                        }
                    }
                    
                    HStack {
                        Text("Difficulty: \(difficulties[Int(selectedDifficultyIndex)])")
                        Spacer()
                        Slider(value: $selectedDifficultyIndex, in: 0...3, step: 0.1) // Slider for difficulty
                            .onChange(of: selectedDifficultyIndex) { oldValue, newValue in
                                selectedDifficulty = difficulties[Int(newValue)] // Update selected difficulty
                            }
                    }
                    
                    HStack {
                        Text("Select Type")
                        Spacer()
                        
                        Menu {
                            ForEach(types, id: \.self) { type in
                                Button(action: {
                                    selectedType = type
                                }) {
                                    Text(type)
                                }
                            }
                        } label: {
                            Text(selectedType)
                        }
                        
                    }
                    HStack {
                        Text("Timer Duration")
                        Spacer()
                        Menu {
                            ForEach(durations, id: \.self) { duration in
                                Button(action: {
                                    selectedDuration = "\(duration) seconds"
                                }) {
                                    Text("\(duration) seconds")
                                }
                            }
                        } label: {
                            Text(selectedDuration)
                        }
                        
                    
                    }
                    
                }
            }
            .navigationTitle("Trivia Game")
        }
        
    }
}

#Preview {
    ContentView()
}
