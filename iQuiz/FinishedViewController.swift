//
//  FinishedViewController.swift
//  iQuiz
//
//  Created by Olivia Kim on 2/19/26.
//

import UIKit

class FinishedViewController: UIViewController {

    @IBOutlet weak var performanceLabel: UILabel!
    @IBOutlet weak var scoreLabel: UILabel!

    var quiz: Quiz!
    var correctCount: Int!

    override func viewDidLoad() {
        super.viewDidLoad()
        showResults()
    }

    func showResults() {
        let total = quiz.questions.count
        scoreLabel.text = "\(correctCount!) of \(total) correct"

        if correctCount == total {
            performanceLabel.text = "Perfect!"
        } else if correctCount > total / 2 {
            performanceLabel.text = "Almost!"
        } else {
            performanceLabel.text = "Keep practicing!"
        }
    }

    @IBAction func doneTapped(_ sender: UIButton) {
        navigationController?.popToRootViewController(animated: true)
    }
}
