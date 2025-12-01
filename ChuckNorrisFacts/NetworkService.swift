//
//  NetworkService.swift
//  ChuckNorrisFacts
//
//  Created by Toha Shilin on 30.11.25.
//
import Foundation

struct NetworkService {
    static func loadFact(completion: @escaping (Result<Fact, Error>) -> Void) {
        let session = URLSession.shared
        
        
        guard let url = URL(string: "https://api.chucknorris.io/jokes/random") else {
            return
        }
        
        let task = session.dataTask(with: url) { data, response, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }

            guard
                let httpResponse = response as? HTTPURLResponse,
                httpResponse.statusCode == 200
            else {
                completion(.failure(NSError(domain: "badHttp", code: 0)))
                return
            }

            guard let data = data else {
                completion(.failure(NSError(domain: "noData", code: 0)))
                return
            }

            do {
                let fact = try JSONDecoder().decode(Fact.self, from: data)
                completion(.success(fact))
            } catch {
                completion(.failure(error))
            }
        }

        task.resume()
    }
}
