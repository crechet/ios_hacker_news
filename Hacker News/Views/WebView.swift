//
//  WebView.swift
//  Hacker News
//
//  Created by Chern on 14.05.2025.
//
import Foundation
import SwiftUI
import WebKit

struct WebView: UIViewRepresentable  {
    let urlString: String?

    func makeUIView(context: Context) -> WKWebView {
        return WKWebView()
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        if let safeString = urlString {
            if let url = URL(string: safeString) {
                let request = URLRequest(url: url)
                webView.load(request)
            }
        }
    }
}
