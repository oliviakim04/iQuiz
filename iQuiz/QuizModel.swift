//
//  QuizModel.swift
//  iQuiz
//
//  Created by Olivia Kim on 2/19/26.
//

struct Question {
    let text: String
    let answers: [String]
    let correctIndex: Int
}

struct Quiz {
    let title: String
    let questions: [Question]
}

