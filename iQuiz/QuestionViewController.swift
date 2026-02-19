//
//  QuestionViewController.swift
//  iQuiz
//
//  Created by Olivia Kim on 2/19/26.
//

import UIKit

class QuestionViewController: UIViewController {

    @IBOutlet weak var questionLabel: UILabel!
    @IBOutlet weak var answersStackView: UIStackView!
    @IBOutlet weak var submitButton: UIButton!

    var quiz: Quiz!
    var questionIndex = 0
    var selectedIndex: Int?
    var correctCount = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        let swipeRight = UISwipeGestureRecognizer(target: self, action: #selector(handleSwipeRight))
        swipeRight.direction = .right
        view.addGestureRecognizer(swipeRight)

        let swipeLeft = UISwipeGestureRecognizer(target: self, action: #selector(handleSwipeLeft))
        swipeLeft.direction = .left
        view.addGestureRecognizer(swipeLeft)
        loadQuestion()
        showSwipeTipIfNeeded()
    }
    
    @objc func handleSwipeRight() {
        submitTapped(UIButton())
    }

    @objc func handleSwipeLeft() {
        navigationController?.popToRootViewController(animated: true)
    }
    
    func showSwipeTipIfNeeded() {
        let hasSeenTip = UserDefaults.standard.bool(forKey: "hasSeenSwipeTip")

        if !hasSeenTip {
            let alert = UIAlertController(
                title: "Tip",
                message: "Swipe right to submit or continue.\nSwipe left to exit the quiz.",
                preferredStyle: .alert
            )

            alert.addAction(UIAlertAction(title: "Got it", style: .default))

            present(alert, animated: true)

            UserDefaults.standard.set(true, forKey: "hasSeenSwipeTip")
        }
    }


    func loadQuestion() {
        let question = quiz.questions[questionIndex]
        questionLabel.text = question.text

        answersStackView.arrangedSubviews.forEach { $0.removeFromSuperview() }

        for (index, answer) in question.answers.enumerated() {
            let button = UIButton(type: .system)
            button.setTitle(answer, for: .normal)
            button.tag = index
            button.addTarget(self, action: #selector(selectAnswer(_:)), for: .touchUpInside)
            answersStackView.addArrangedSubview(button)
        }

        selectedIndex = nil
    }

    @objc func selectAnswer(_ sender: UIButton) {
        selectedIndex = sender.tag
    }

    @IBAction func submitTapped(_ sender: UIButton) {
        performSegue(withIdentifier: "toAnswer", sender: nil)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let answerVC = segue.destination as? AnswerViewController {
            answerVC.quiz = quiz
            answerVC.questionIndex = questionIndex
            answerVC.selectedIndex = selectedIndex
            answerVC.correctCount = correctCount
        }
    }
}
