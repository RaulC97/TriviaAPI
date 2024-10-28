//
//  QuestionResponse.swift
//  TriviaGame
//
//  Created by Raul Chavez on 10/28/24.
//

import SwiftUI

struct QuestionResponse: Codable {
    
    let results: [Question]
}

struct Question: Codable {
    
    let type: String
    let difficulty: String
    let category: String
    let question: String
    let correct_answer: String
    let incorrect_answers: [String]
}


