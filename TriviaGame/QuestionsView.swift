//
//  QuestionsView.swift
//  TriviaGame
//
//  Created by Raul Chavez on 10/28/24.
//

import SwiftUI

struct QuestionsView: View {
    
    let questions: [Question]
    
    var body: some View {
        
        ScrollView {
            LazyVStack {
                ForEach(questions) { question in
                    QuestionFrame(question: question)
                }
            }
        }
        
    }
}

struct QuestionFrame: View {
    let question: Question
    
    var body: some View {
        if question.type == "boolean" {
            Rectangle()
                .aspectRatio(3/5, contentMode: .fit)
                .foregroundColor(/*@START_MENU_TOKEN@*/.blue/*@END_MENU_TOKEN@*/)
                .cornerRadius(40.0)
                .overlay() {
                    VStack (spacing:50){
                        Text(question.question) // Display the question text
                            .font(.title)
                            .bold()
                            .foregroundStyle(.white)
                            .padding()
                        
                        Text(question.correct_answer) // Display the correct answer text
                            .font(.title)
                            .bold()
                            .foregroundStyle(.white)
                            .padding()
                        Text(question.incorrect_answers[0])
                            .font(.title)
                            .bold()
                            .foregroundStyle(.white)
                            .padding()
                    }
                    
                }
                .padding(.horizontal)
                .cornerRadius(10)
        }
        else {
            Rectangle()
                .aspectRatio(3/5, contentMode: .fit)
                .foregroundColor(/*@START_MENU_TOKEN@*/.blue/*@END_MENU_TOKEN@*/)
                .cornerRadius(40.0)
                .overlay() {
                    VStack (spacing:5){
                        Text(question.question) // Display the question text
                            .font(.title)
                            .bold()
                            .foregroundStyle(.white)
                            .padding()
                        
                        Text(question.correct_answer) // Display the correct answer text
                            .font(.title)
                            .bold()
                            .foregroundStyle(.white)
                            .padding()
                        Text(question.incorrect_answers[0])
                            .font(.title)
                            .bold()
                            .foregroundStyle(.white)
                            .padding()
                        Text(question.incorrect_answers[1])
                            .font(.title)
                            .bold()
                            .foregroundStyle(.white)
                            .padding()
                        Text(question.incorrect_answers[2])
                            .font(.title)
                            .bold()
                            .foregroundStyle(.white)
                            .padding()
                    }
                    
                }
                .padding(.horizontal)
                .cornerRadius(10)
        }
    }
    
}

#Preview {
    QuestionsView(questions: Question.mocked)
}
