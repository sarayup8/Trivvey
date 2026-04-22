//
//  Question.swift
//  Trivvey
//
//  Created by Sarayu Pesala on 4/9/26.
//

import Foundation

struct Question: Codable, Identifiable {
    let id = UUID()
    let question: String
    let A: String
    let B: String
    let C: String
    let D: String
    let answer: String
    
    // Tells the decoder what to look for in the JSON. It ignores the rest (id is not in the JSON).
    enum CodingKeys: String, CodingKey {
        case question, A, B, C, D, answer
    }
}
