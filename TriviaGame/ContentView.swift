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
    
    @State private var selectedCategoryId: Int = 0
    //private let categories = ["Any Category","Science", "History", "Geography", "Entertainment"]
    
    @State private var selectedType: String = "Any Type"
    private let types = ["Any type","Mulitple choice", "True/False"]
    
    @State private var selectedDuration: String = "30 seconds"
    private let durations = [30, 60, 90, 120]
    
    
    private let difficulties = ["Any Difficulty", "Easy", "Medium", "Hard"]
    
    @State private var selectedDifficulty: String = "Easy"
    
    @State private var selectedDifficultyIndex: Double = 0 // New state for slider index

    
    // Testing for categories in API
    
    @State private var categoriesAPI: [Category] = [] // Updated to hold fetched categories
    
    var body: some View {
        
        NavigationStack{
            Form {
                Section{
                    TextField("Number of questions", text: $inputText)
                    HStack {
                        Text("Select Category")
                        Spacer()
                        Menu {
                            ForEach(categoriesAPI, id: \.self) { category in
                                Button(action: {
                                    selectedCategory = category.name // Update to use category.name
                                    selectedCategoryId = category.id
                                }) {
                                    Text(category.name) // Update to display category.name
                                }
                            }
                        } label: {
                            Text(selectedCategory)
                        }
                        .onAppear(perform: {
                            Task {
                                await fetchCategories()
                            }
                        })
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
    private func fetchCategories() async {
        let url = URL(string: "https://opentdb.com/api_category.php")!
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            let triviaResponse = try JSONDecoder().decode(TriviaResponse.self, from: data)
            
            // Update categories with fetched data
            let categories = triviaResponse.trivia_categories
            
            for category in categories {
                print(category.name)
            }
            
            self.categoriesAPI = categories
            
        } catch {
            print(error.localizedDescription)
        }
    }
}

#Preview {
    ContentView()
}
