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

struct Question: Codable, Identifiable, Hashable {
    
    let id = UUID()
    let type: String
    let difficulty: String
    let category: String
    let question: String
    let correct_answer: String
    let incorrect_answers: [String]
}

extension Question {
    static var mocked: [Question] {
        // Safely unwrap the URL and handle potential errors
        guard let jsonUrl = Bundle.main.url(forResource: "mockQuestions", withExtension: "json") else {
            print("Error: mockQuestions.json not found.")
            return [] // Return an empty array to avoid crash
        }
        
        do {
            let data = try Data(contentsOf: jsonUrl)
            let questions = try JSONDecoder().decode(QuestionResponse.self, from: data)
            return questions.results
        } catch {
            print("Error decoding JSON: \(error)")
            return [] // Return an empty array to avoid crash
        }
    }
}

