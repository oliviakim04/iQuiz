//
//  AnswerViewController.swift
//  iQuiz
//
//  Created by Olivia Kim on 2/19/26.
//

import UIKit

class AnswerViewController: UIViewController {

    @IBOutlet weak var questionLabel: UILabel!
    @IBOutlet weak var resultLabel: UILabel!

    var quiz: Quiz!
    var questionIndex: Int!
    var selectedIndex: Int?
    var correctCount: Int!

    override func viewDidLoad() {
        super.viewDidLoad()
        let swipeRight = UISwipeGestureRecognizer(target: self, action: #selector(handleSwipeRight))
        swipeRight.direction = .right
        view.addGestureRecognizer(swipeRight)

        let swipeLeft = UISwipeGestureRecognizer(target: self, action: #selector(handleSwipeLeft))
        swipeLeft.direction = .left
        view.addGestureRecognizer(swipeLeft)
        showAnswer()
    }
    
    @objc func handleSwipeRight() {
        nextTapped(UIButton())
    }

    @objc func handleSwipeLeft() {
        navigationController?.popToRootViewController(animated: true)
    }

    func showAnswer() {
        let question = quiz.questions[questionIndex]
        questionLabel.text = question.text

        if selectedIndex == question.correctIndex {
            resultLabel.text = "Correct!"
            correctCount += 1
        } else {
            let correctAnswer = question.answers[question.correctIndex]
            resultLabel.text = "Wrong! Correct answer: \(correctAnswer)"
        }
    }

    @IBAction func nextTapped(_ sender: UIButton) {
        if questionIndex + 1 < quiz.questions.count {
            performSegue(withIdentifier: "toNextQuestion", sender: nil)
        } else {
            performSegue(withIdentifier: "toFinished", sender: nil)
        }
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let questionVC = segue.destination as? QuestionViewController {
            questionVC.quiz = quiz
            questionVC.questionIndex = questionIndex + 1
            questionVC.correctCount = correctCount
        }

        if let finishedVC = segue.destination as? FinishedViewController {
            finishedVC.quiz = quiz
            finishedVC.correctCount = correctCount
        }
    }
}
