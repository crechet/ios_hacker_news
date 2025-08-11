//
//  NetworkManager.swift
//  Hacker News
//
//  Created by Chern on 14.05.2025.
//

import Foundation

class NetworkManager: ObservableObject {
    /// @Published will allow to track the `posts` value in the other classes.
    @Published var posts = [Post]()

    func fetchData() {
        if let url = URL(string: "https://hn.algolia.com/api/v1/search?tags=front_page") {
            let session = URLSession(configuration: .default)
            let task = session.dataTask(with: url) { data, response, error in
                if error == nil {
                    let decoder = JSONDecoder()

                    if let safeData = data {
                        do {
                            let results = try decoder.decode(Results.self, from: safeData)

                            /// Set posts value.
                            DispatchQueue.main.async {
                                self.posts = results.hits
                            }
                        } catch {
                            print("Error during fetchData: \(error)")
                        }
                    }
                }
            }

            task.resume()
        }
    }
}
