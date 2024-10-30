//
//  QuestionsView.swift
//  TriviaGame
//
//  Created by Raul Chavez on 10/28/24.
//


import SwiftUI

struct QuestionsView: View {
    
    let questions: [Question]
    @State var selectedDurationId: Int
    @State private var score: Int = 0
    @State private var selectedAnswer: String?
    @State private var showAlert: Bool = false
    @State private var showResults: Bool = false
    @State private var timerEnded: Bool = false
    @State private var stopTimmer: Bool = false
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        VStack {
            VStack {
                Text("\(selectedDurationId) remaining")
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                    .bold()
            }
            .frame(maxWidth: .infinity)
            .frame(height: 30)
            .background(.green)
            
            ScrollView {
                LazyVStack {
                    ForEach(questions) { question in
                        QuestionFrame(question: question, score: $score, showResults: showResults)
                    }
                }
            }
            VStack {
                Button("Show Results") {
                    showResults = true
                    showAlert = true
                    stopTimmer = true
                }
                .padding()
                .frame(width: 350)
                .background(Color.yellow)
                .cornerRadius(30)
                .foregroundColor(.white)
                .bold()
                .shadow(color: Color.red, radius: 4, y: 2)
                .alert(isPresented: $showAlert) {
                    Alert(
                        title: Text("Your Score"),
                        message: Text("Score: \(score) out of \(questions.count)"),
                        dismissButton: .default(Text("OK"))
                    )
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 80)
            .background(.green)
        }
        .onReceive(timer) { timer in
            
            if selectedDurationId > 0 && !stopTimmer {
                selectedDurationId -= 1
            } else if !timerEnded {
                timerEnded = true
                showAlert = true
                showResults = true
                
            }
        }
        .alert(isPresented: $showAlert) {
            Alert(
                title: Text("Times up!"),
                message: Text("Score: \(score) our of \(questions.count)"),
                dismissButton: .default(Text("Ok"))
                )

        }
            
        
    }

    


}

struct QuestionFrame: View {
    let question: Question
    @Binding var score: Int
    var answers: [String] {([question.correct_answer] + question.incorrect_answers).shuffled()}
    @State private var selectedAnswer: String?
    var showResults: Bool
    
    
    var body: some View {
        
        VStack {
            HStack {
                Text(question.question)
                    .bold()
                    .padding()
                    .font(.title)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                if showResults && selectedAnswer == nil {
                    Text("❌")
                        .foregroundColor(.red)
                }
            }
            
            ForEach(answers, id: \.self) { answer in
                
                Button(action: {
                    if let previousAnswer = selectedAnswer {
                        if previousAnswer == question.correct_answer && answer != question.correct_answer {
                            score -= 1
                        } else if previousAnswer != question.correct_answer && answer == question.correct_answer {
                            score += 1
                        }
                    }
                    selectedAnswer = answer
                    print(score)
                    // Button action here
                }) {
                    HStack {
                        Text(answer)
                            .font(.title2)
                            .bold()
                            .padding()
                            .foregroundColor(.black)
                        
                        Spacer()
                        if showResults && answer == question.correct_answer && selectedAnswer != nil {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.green)
                        }
                    }
                    .background(Color.white)
                    .cornerRadius(20)
                }
            

            }
            .background(Color.white)
            .cornerRadius(20)
            .frame(maxWidth: .infinity,alignment: .leading)

        }
        .padding()
        .background(Color(.green).opacity(0.3))
        .padding()
    }
}

#Preview {
    QuestionsView(questions: Question.mocked,selectedDurationId: 30)
}
