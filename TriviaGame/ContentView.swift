//
//  ContentView.swift
//  TriviaGame
//
//  Created by Raul Chavez on 10/23/24.
//

import SwiftUI

struct ContentView: View {

    // Gives us a list of questions based on what the form was filled with
    @State private var questionsAPI: [Question] = []
    
    
    // Gives me the number of questions
    @State private var inputText: String = "1"
    


    
    // Gives me the id for the category
    // Gets all the id and catergory names form api
    @State private var categoriesAPI: [Category] = []
    
    
    //Give me the id for which category was selected
    // default category is "any category", with id = 0.
    // during parsing for questions, if id = 0 will make an empty string
    @State private var selectedCategory: String = "Any Category"
    
    @State private var selectedCategoryId: Int = 0
    
    
    // Gives me the Id for the type of questions
    @State private var selectedType: String = "Any Type"
    private let types = ["Any type","Mulitple choice", "True/False"]
    
    @State private var selectedTypeId: String = ""

    
    @State private var selectedDuration: String = "30 seconds"
    private let durations = [30, 60, 90, 120]
    
    
    // gives me id for which difficulty was seleceted
    private let difficulties = ["Any Difficulty", "Easy", "Medium", "Hard"]
    
    @State private var selectedDifficulty: String = "Any Difficulty"
    
    
    @State private var selectedDifficultyIndex: Double = 0 // New state for slider index

    
    @State private var questionsURL: String = ""
    
    
    // Dictionary to map types to their IDs
    private let typeMapping: [String: String] = [
        "Mulitple choice": "multiple",
        "True/False": "boolean",
        "Any type": ""
    ]
    


    @State private var navigateToQuestions: Bool = false // New state for navigation

    var body: some View {
        VStack() {
            Text("Trivia Game")
                .foregroundColor(Color.white)
                .bold()
                .font(.largeTitle)
            
            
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
                                        print(selectedCategoryId)
                                    }) {
                                        Text(category.name) // Update to display category.name
                                    }
                                }
                            } label: {
                                Text(selectedCategory)
                                    .foregroundColor(.black)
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
                            Slider(value: $selectedDifficultyIndex, in: 0...3, step: 0.3) // Slider for difficulty
                                .onChange(of: selectedDifficultyIndex) { oldValue, newValue in
                                    selectedDifficulty = difficulties[Int(newValue)] // Update selected difficulty
                                    print("\(selectedDifficulty)") // Print the selected difficulty
                                }
                        }
                        
                        HStack {
                            Text("Select Type")
                            Spacer()
                            
                            Menu {
                                ForEach(types, id: \.self) { type in
                                    Button(action: {
                                        selectedType = type
                                        selectedTypeId = typeMapping[type] ?? ""
                                        print(selectedTypeId)
                                    }) {
                                        Text(type)
                                    }
                                }
                            } label: {
                                Text(selectedType)
                                    .foregroundColor(.black)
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
                                    .foregroundColor(.black)
                            }
                            
                            
                        }
                        
                    }
                }
                .navigationTitle("Trivia")
                .navigationBarTitleDisplayMode(.inline)
                .navigationBarHidden(true)
                
                // NavigationLink to QuestionsView with timer duration
                NavigationLink(destination: QuestionsView(questions: questionsAPI, timerDuration: Int(selectedDuration.prefix(2)) ?? 30), isActive: $navigateToQuestions) {
                    EmptyView() // Invisible link
                }
            }
            .cornerRadius(4)
            
            Button("Start Trivia") {
                
                var catId: String = ""
                var diffId: String = ""
                var typeId: String = ""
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
                navigateToQuestions = true // Trigger navigation
            }
            .padding()
            .frame(width: 350)
            .background(Color.green)
            .cornerRadius(30)
            .foregroundColor(.white)
            .bold()
            .shadow(color: Color.red, radius: 4, y: 2)

        
        }
        .background(Color.blue)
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
