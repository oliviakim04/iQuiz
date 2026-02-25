//
//  QuizListViewController.swift
//  iQuiz
//
//  Created by Olivia Kim on 2/16/26.
//

import UIKit


class QuizListViewController: UITableViewController {
    var quizzes: [Quiz] = []
    let defaultURL = "http://tednewardsandbox.site44.com/questions.json"

    override func viewDidLoad() {
        super.viewDidLoad()
        loadQuizzes()
        let refreshControl = UIRefreshControl()
        refreshControl.addTarget(self,
                                 action: #selector(refreshData),
                                 for: .valueChanged)
        tableView.refreshControl = refreshControl
    }
    
    @objc func refreshData() {
        loadQuizzes()
        tableView.refreshControl?.endRefreshing()
    }
    
    @IBAction func openSettings(_ sender: Any) {
        if let url = URL(string: UIApplication.openSettingsURLString) {
            UIApplication.shared.open(url)
        }
    }
    
    func loadQuizzes() {
        
        let savedURL = UserDefaults.standard.string(forKey: "quizURL") ?? defaultURL
        
        QuizService.shared.fetchQuizzes(from: savedURL) { result in
            
            switch result {
            case .success(let downloaded):
                self.quizzes = downloaded
                self.tableView.reloadData()
                
            case .failure:
                print("Network failed — loading local data")
                self.loadLocalQuizzes()
            }
        }
    }
    
    func loadLocalQuizzes() {
        guard let url = Bundle.main.url(forResource: "quizzes", withExtension: "json") else {
            print("Local quizzes.json not found")
            return
        }

        do {
            let data = try Data(contentsOf: url)
            let decoded = try JSONDecoder().decode([Quiz].self, from: data)
            self.quizzes = decoded
            self.tableView.reloadData()
            print("Loaded local quizzes")
        } catch {
            print("Local JSON decode error:", error)
        }
    }

    
    func showNetworkError() {
        let alert = UIAlertController(title: "Network Error",
                                      message: "Unable to download quizzes.",
                                      preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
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
        cell.detailTextLabel?.text = quiz.desc
                                
        let icons = ["plus.slash.minus", "laptopcomputer", "atom"]

        if indexPath.row < icons.count {
            cell.imageView?.image = UIImage(systemName: icons[indexPath.row])
        }

        return cell
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        
        if segue.identifier == "toQuestion",
           let questionVC = segue.destination as? QuestionViewController,
           let indexPath = tableView.indexPathForSelectedRow {
            
            let selectedQuiz = quizzes[indexPath.row]
            
            questionVC.quiz = selectedQuiz
            questionVC.questionIndex = 0
            questionVC.correctCount = 0
        }
    }


}
