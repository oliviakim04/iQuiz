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
}
