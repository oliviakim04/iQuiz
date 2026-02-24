//
//  QuizModel.swift
//  iQuiz
//
//  Created by Olivia Kim on 2/19/26.
//

struct Quiz: Codable {
    let title: String
    let desc: String
    let questions: [Question]
}

struct Question: Codable {
    let text: String
    let answers: [String]
    let answer: String
    
    var correctIndex: Int {
        return (Int(answer) ?? 1) - 1
    }
}

