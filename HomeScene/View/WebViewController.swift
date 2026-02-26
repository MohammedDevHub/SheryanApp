//
//  WebViewController.swift
//  Sheryan
//
//  Created by Ahmed Emad on 21/02/2026.
//

import UIKit
import WebKit

class WebViewController: UIViewController {

    var urlString: String?
    private var webView: WKWebView!

    override func viewDidLoad() {
        super.viewDidLoad()

        webView = WKWebView(frame: view.bounds)
        webView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(webView)

        if let urlString = urlString,
           let url = URL(string: urlString) {
            let request = URLRequest(url: url)
            webView.load(request)
        }
    }
}
