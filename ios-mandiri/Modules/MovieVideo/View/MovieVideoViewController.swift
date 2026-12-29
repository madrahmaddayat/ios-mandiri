//
//  MovieVideoViewController.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import UIKit
import WebKit

class MovieVideoViewController: UIViewController {

    @IBOutlet weak var contentStackView: UIStackView!
    @IBOutlet weak var webView: WKWebView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    @IBOutlet weak var messageStackView: UIStackView!
    @IBOutlet weak var messageLabel: UILabel!
    @IBOutlet weak var retryButton: UIButton!

    private let presenter: MovieVideoPresenterProtocol

    init(presenter: MovieVideoPresenterProtocol) {
        self.presenter = presenter
        super.init(nibName: "MovieVideoViewController", bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) is not supported")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Trailer"
        webView.scrollView.isScrollEnabled = false
        presenter.viewDidLoad()
    }

    @IBAction func retryTapped(_ sender: UIButton) {
        presenter.didTapRetry()
    }

    @IBAction func openYoutubeTapped(_ sender: UIButton) {
        presenter.didTapOpenYoutube()
    }
}

extension MovieVideoViewController: MovieVideoViewProtocol {
    func render(_ state: MovieVideoState) {
        activityIndicator.stopAnimating()
        contentStackView.isHidden = true
        messageStackView.isHidden = true

        switch state {
        case .loading:
            activityIndicator.startAnimating()
        case .loaded(let video):
            contentStackView.isHidden = false
            showVideo(video)
        case .empty:
            showMessage("Trailer belum tersedia.", canRetry: false)
        case .error(let message):
            showMessage(message, canRetry: true)
        }
    }

    private func showVideo(_ video: MovieVideoModel) {
        titleLabel.text = video.title
        var request = URLRequest(url: video.embedUrl)
        request.setValue("https://\(Bundle.main.bundleIdentifier ?? "")", forHTTPHeaderField: "Referer")
        webView.load(request)
    }

    private func showMessage(_ message: String, canRetry: Bool) {
        messageLabel.text = message
        retryButton.isHidden = !canRetry
        messageStackView.isHidden = false
    }
}
