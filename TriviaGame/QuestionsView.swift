//
//  QuestionsView.swift
//  TriviaGame
//
//  Created by Raul Chavez on 10/28/24.
//

import SwiftUI

struct QuestionsView: View {
    
    let questions: [Question]
    var timerDuration: Int
    
    var body: some View {
        
        Text("Timer Duration: \(timerDuration) seconds")
            .font(/*@START_MENU_TOKEN@*/.title/*@END_MENU_TOKEN@*/)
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
    @State private var selectedAnswer: String? // Track the selected answer
    @State private var isCorrect: Bool = false // Track if the answer is correct
    
    var body: some View {
        
        VStack {
            Text(question.question)
                .font(.headline)
                .bold()
                .padding()
                .frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/,alignment: .leading)
            Button(action: {
                selectedAnswer = question.correct_answer
                isCorrect = true
            }) {
                HStack {
                    Text(question.correct_answer)
                        .font(.title2)
                        .bold()
                        .padding()
                        .foregroundColor(.black)
                    
                    Spacer()
                        
                    //                        .background(Color(.lightGray))
                    //                        .foregroundColor(.black)
                    //                        .cornerRadius(10)
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 24))
                        .padding()
                        .foregroundColor(.green)
                }
                .background(Color.white)
                .cornerRadius(20)
                .frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/,alignment: .leading)


            }
            
            //ForEach(question.incorrect_answers, id: \.self) { answer in
            ForEach(question.incorrect_answers, id: \.self) { answer in
                Button(action: {
                    selectedAnswer = answer
                    isCorrect = false
                }) {
                    HStack {
                        Text(answer)
                            .font(.title2)
                            .bold()
                            .padding()
                            .foregroundColor(.black)
                        
                        Spacer()

                        Image(systemName: "x.circle.fill")
                            .font(.system(size: 24))
                            .padding()
                            .foregroundColor(.red)
                    }
                }
            }
            .background(Color.white)
            .cornerRadius(20)
            .frame(maxWidth: .infinity,alignment: .leading)
            

        }
        
        .padding()
        .cornerRadius(30.0)
        .background(Color(.lightGray).opacity(0.5))
        .padding()

    }
}

#Preview {
    QuestionsView(questions: Question.mocked, timerDuration: 30)
}
