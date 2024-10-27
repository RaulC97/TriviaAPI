//
//  TriviaResponse.swift
//  TriviaGame
//
//  Created by Raul Chavez on 10/27/24.
//

import SwiftUI

struct TriviaResponse: Codable {
    
    let data: [Trivia]
    
}

struct Trivia: Codable {
    
    let id: String
    let name: String
}
