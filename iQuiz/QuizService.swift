//
//  QuizService.swift
//  iQuiz
//
//  Created by Olivia Kim on 2/23/26.
//

import Foundation

class QuizService {
    
    static let shared = QuizService()
    
    func fetchQuizzes(from urlString: String,
                      completion: @escaping (Result<[Quiz], Error>) -> Void) {
        
        guard let url = URL(string: urlString) else { return }
        
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
                return
            }
            
            guard let data = data else { return }
            
            do {
                let quizzes = try JSONDecoder().decode([Quiz].self, from: data)
                DispatchQueue.main.async {
                    completion(.success(quizzes))
                }
            } catch {
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
            }
        }
        
        task.resume()
    }
}
