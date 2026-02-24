//
//  SettingsViewController.swift
//  iQuiz
//
//  Created by Olivia Kim on 2/23/26.
//

import UIKit

class SettingsViewController: UIViewController {
    
    @IBOutlet weak var urlTextField: UITextField!
    
    let defaultURL = "http://tednewardsandbox.site44.com/questions.json"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let savedURL = UserDefaults.standard.string(forKey: "quizURL") ?? defaultURL
        urlTextField.text = savedURL
    }
    
    @IBAction func checkNowTapped(_ sender: UIButton) {
        
        guard let url = urlTextField.text else { return }
        
        UserDefaults.standard.set(url, forKey: "quizURL")
        
        QuizService.shared.fetchQuizzes(from: url) { result in
            
            switch result {
            case .success:
                self.showAlert(title: "Success", message: "Quizzes updated.")
            case .failure:
                self.showAlert(title: "Error", message: "Failed to fetch quizzes.")
            }
        }
    }
    
    func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title,
                                      message: message,
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
