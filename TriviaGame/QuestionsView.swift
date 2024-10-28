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
                    Text(question.question)
                }
            }
        }
        
    }
}

#Preview {
    QuestionsView(questions: Question.mocked)
}
