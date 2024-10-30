//
//  ContentView.swift
//  TriviaGame
//
//  Created by Raul Chavez on 10/23/24.
//

import SwiftUI

struct ContentView: View {
    
    // Helps me get the number of questions. When launching the app, defaults to 1
    @State private var inputText: String = "1"
    
    // Help me get a list of categories, along with their id from trivia database
    @State private var categoriesAPI: [Category] = []
    @State private var selectedCategory: String = "Any Category"
    @State private var selectedCategoryId: Int = 0
    
    // Helps us know which difficulty to get
    @State private  var selectedDifficulty: String = "Any Difficulty"
    private let difficulties = ["Any Difficulty", "Easy", "Medium", "hard"]
    @State private var selectedDifficultyIndex: Double = 0
    
    // Helps us know which type of question we will choose from multiple or true/false
    @State private var selectedType: String = "Any Type"
    private let types = ["Any Type", "Multiple Choice", "True/False"]
    @State private var selectedTypeId: String = ""
    private let typeMapping = ["Any Type": "", "Multiple Choice": "multiple", "True/False": "boolean"]
    
    //Helps us set a timer for how long each question should take
    @State private var selectedDuration: String = "30 seconds"
    private let durations = ["30 seconds", "60 seonds", "90 seconds", "120 seconds", "3 seconds"]
    @State private var selectedDurationId: Int = 30
    private let durationMapping = ["30 seconds": 30, "60 seconds": 60, "90 seconds": 90, "120 seconds": 120, "3 seconds": 3]
    
    // Stores the urk
    @State private var questionsURL: String = ""
    
    // Helps us get the url for questions given what is filled out
    @State private var questionsAPI: [Question] = []
    
    @State private var isNavigating: Bool = false
    
    
    var body: some View {
        
        NavigationStack {
            // A title that says Trivia game
            VStack {
                // Creates a large title in a blue frame
                Text("Trivia Game")
                    .padding()
                    .foregroundStyle(.white)
                    .bold()
                    .font(.largeTitle)
            }
            .frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/)
            .frame(height: 80)
            .background(.blue)
            
            
            // Start of Form
            Form {
                
                Section {
                    
                    // Allows you to change the number of questions that will appear. On program start, defaults to 1
                    HStack {
                        Text("Enter the number of questions")
                        
                        Spacer()
                        
                        TextField("", text: $inputText)
                            .frame(width: 115)
                            .multilineTextAlignment(/*@START_MENU_TOKEN@*/.leading/*@END_MENU_TOKEN@*/)
                    }
                    
                    // Allows use to select the category based on the ones on Trivia Database
                    HStack {
                        Text("Select Category")
                        
                        Spacer()
                        
                        Menu {
                            ForEach(categoriesAPI, id: \.self) { category in
                                
                                Button(action: {
                                    selectedCategory = category.name
                                    selectedCategoryId = category.id
                                    // uncomment to print to console
                                    // print(selecetedCategoryId)
                                }) {
                                    Text(category.name)
                                }
                                
                            }
                        } label: {
                            Text(selectedCategory)
                                .foregroundStyle(.black)
                        }
                        .onAppear(perform: {
                            Task {
                                await fetchCategories()
                            }
                        })
                    }
                    
                    // Allows users to choose a difficulty using a slider
                    HStack {
                        
                        Text("Difficulty: \(difficulties[Int(selectedDifficultyIndex)])")
                        
                        Slider(value: $selectedDifficultyIndex, in: 0...3, step: 0.3)
                            .onChange(of: selectedDifficultyIndex) {
                                oldValue, newValue in selectedDifficulty = difficulties[Int(newValue)]
                                
                                // uncomment to print to console
                                print("\(selectedDifficulty)")
                            }
                    }
                    
                    // Allows you to choose a type of question
                    HStack {
                        
                        Text("Select Type")
                        
                        Spacer()
                        
                        Menu {
                            ForEach(types, id:\.self) { type in
                                Button(action: {
                                    selectedType = type
                                    selectedTypeId = typeMapping[type] ?? ""
                                    
                                    // uncomment to print to console
                                    print(selectedTypeId)
                                }) {
                                    Text(type)
                                }
                            }
                        } label: {
                            Text(selectedType)
                                .foregroundStyle(.black)
                        }
                        .frame(width: 160)
                        .multilineTextAlignment(.leading)
                        
                    }
                    
                    
                    // Helps me pick a timer
                    HStack {
                        
                        Text("Select Timer")
                        
                        Spacer()
                        
                        Menu {
                            ForEach(durations, id: \.self) {
                                
                                duration in
                                Button(action: {
                                    selectedDuration = duration
                                    selectedDurationId = durationMapping[duration] ?? 30
                                    // uncomment to print id to console
                                    // print(selectedDurationId)
                                    
                                }) {
                                    Text(duration)
                                }
                            }
                        } label: {
                            Text(selectedDuration)
                                .foregroundStyle(.black)
                        }
                        .frame(width: 140)
                    }
                    
                    
                    
                }
            }
            .cornerRadius(20)
            .navigationTitle("TriviaForm")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarHidden(true)
            
            // end of form
            
            
            // Start of Start Trivia frame
            VStack {
                NavigationLink(destination: QuestionsView(questions: questionsAPI, selectedDurationId: selectedDurationId), isActive: $isNavigating) {
                    Button("Start Trivia") {
                        var catId = ""
                        var diffId = ""
                        var typeId = ""
                        
                        if selectedCategoryId != 0 {
                            catId = "&category=\(selectedCategoryId)"
                        }
                        if selectedDifficulty != "Any Difficulty" {
                            diffId = "&difficulty=\(selectedDifficulty.lowercased())"
                        }
                        if selectedTypeId != "" {
                            typeId = "&type=\(selectedTypeId)"
                        }
                        
                        questionsURL = ("https://opentdb.com/api.php?amount=\(inputText)\(catId)\(diffId)\(typeId)")
                        
                        print("\(questionsURL)")
                        Task {
                            await fetchQuestions()
                        }
                        isNavigating = true

                    }
                    .padding()
                    .frame(width: 350)
                    .background(Color.green)
                    .cornerRadius(30)
                    .foregroundStyle(.white)
                    .bold()
                    .shadow(color: Color.red, radius: 4, y:2)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 80)
            .background(.blue)
        }
        
    }
    
    private func fetchCategories() async {
        
        let url = URL(string:"https://opentdb.com/api_category.php")!
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            let triviaResponse = try JSONDecoder().decode(TriviaResponse.self, from: data)
            
            let categories = triviaResponse.trivia_categories
            
            self.categoriesAPI = categories
            self.categoriesAPI.append(Category(id: 0, name: "Any Category"))
            
            
        } catch {
            print(error.localizedDescription)
        }
    }
    
    private func fetchQuestions() async {
        let url = URL(string: questionsURL)!
        
        do {
            
            let (data, _) = try await URLSession.shared.data(from: url)
            
            let questionResponse = try JSONDecoder().decode(QuestionResponse.self, from: data)
            
            let questions = questionResponse.results
            
            for question in questions {
                print(question.question)
            }
            self.questionsAPI = questions
        
        } catch {
            print(error.localizedDescription)
        }
    }
    
}

#Preview {
    ContentView()
}
