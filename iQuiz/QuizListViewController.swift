//
//  QuizListViewController.swift
//  iQuiz
//
//  Created by Olivia Kim on 2/16/26.
//

import UIKit

struct QuizTopic {
    let title: String
    let description: String
    let iconName: String
}

class QuizListViewController: UITableViewController {
    
    @IBAction func settingsTapped(_ sender: UIBarButtonItem) {
        let alert = UIAlertController(title: "Settings",
                                      message: "Settings go here",
                                      preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "OK",
                                      style: .default,
                                      handler: nil))
        
        present(alert, animated: true)
    }

    let quizzes = [
        QuizTopic(title: "Mathematics",
                  description: "Test your math skills",
                  iconName: "plus.slash.minus"),
        
        QuizTopic(title: "Marvel Super Heroes",
                  description: "Test your Marvel hero knowledge",
                  iconName: "laptopcomputer"),
        
        QuizTopic(title: "Science",
                  description: "Test your knowledge of science",
                  iconName: "atom")
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    override func tableView(_ tableView: UITableView,
                            numberOfRowsInSection section: Int) -> Int {
        return quizzes.count
    }

    override func tableView(_ tableView: UITableView,
                            cellForRowAt indexPath: IndexPath)
                            -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "QuizCell", for: indexPath)


        let quiz = quizzes[indexPath.row]

        cell.textLabel?.text = quiz.title
        cell.detailTextLabel?.text = quiz.description
        cell.imageView?.image = UIImage(systemName: quiz.iconName)

        return cell
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toQuestion",
           let questionVC = segue.destination as? QuestionViewController,
           let indexPath = tableView.indexPathForSelectedRow {

            let selectedTopic = quizzes[indexPath.row]
            var selectedQuestions: [Question] = []

            switch indexPath.row {
            case 0:
                selectedQuestions = [
                    Question(
                        text: "What is 7 × 8?",
                        answers: ["54", "56", "58", "64"],
                        correctIndex: 1
                    ),
                    Question(
                        text: "What is the square root of 81?",
                        answers: ["7", "8", "9", "10"],
                        correctIndex: 2
                    ),
                    Question(
                        text: "What is 15 + 27?",
                        answers: ["42", "40", "41", "43"],
                        correctIndex: 0
                    )
                ]

            case 1:
                selectedQuestions = [
                    Question(
                        text: "Who is Iron Man?",
                        answers: ["Steve Rogers", "Tony Stark", "Bruce Banner", "Thor"],
                        correctIndex: 1
                    ),
                    Question(
                        text: "What is Thor's hammer called?",
                        answers: ["Stormbreaker", "Mjolnir", "Gungnir", "Vanir"],
                        correctIndex: 1
                    ),
                    Question(
                        text: "What metal is Captain America's shield made of?",
                        answers: ["Adamantium", "Vibranium", "Titanium", "Steel"],
                        correctIndex: 1
                    )
                ]

            case 2:
                selectedQuestions = [
                    Question(
                        text: "What planet is known as the Red Planet?",
                        answers: ["Earth", "Venus", "Mars", "Jupiter"],
                        correctIndex: 2
                    ),
                    Question(
                        text: "What gas do humans breathe in?",
                        answers: ["Carbon Dioxide", "Oxygen", "Hydrogen", "Nitrogen"],
                        correctIndex: 1
                    ),
                    Question(
                        text: "What is H2O?",
                        answers: ["Hydrogen", "Salt", "Water", "Oxygen"],
                        correctIndex: 2
                    )
                ]

            default:
                break
            }

            let selectedQuiz = Quiz(
                title: selectedTopic.title,
                questions: selectedQuestions
            )

            questionVC.quiz = selectedQuiz
            questionVC.questionIndex = 0
            questionVC.correctCount = 0
        }
    }


}
