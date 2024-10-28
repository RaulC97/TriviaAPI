//
//  TriviaResponse.swift
//  TriviaGame
//
//  Created by Raul Chavez on 10/27/24.
//

import SwiftUI

struct TriviaResponse: Codable {
    let trivia_categories: [Category]
}

struct Category: Codable,Identifiable, Hashable, Equatable {
    let id: Int
    let name: String
}
