//
//  ContentView.swift
//  Hacker News
//
//  Created by Chern on 14.05.2025.
//

import SwiftUI

struct ContentView: View {
    /// Subscribe on changes on `NetworkManager`.
    @ObservedObject var networkManager = NetworkManager()
    
    var body: some View {
        NavigationView {
            /// Use obsreved property `posts` of `NetworkManager`.
            List(networkManager.posts) { post in
                NavigationLink(destination: DetailView(url: post.url)) {
                    HStack {
                        Text(String(post.points))
                        Text(post.title)
                    }
                }
            }
            .navigationBarTitle("Hacker News")
        }
        .onAppear {
            networkManager.fetchData()
        }
    }
}

#Preview {
    ContentView()
}
