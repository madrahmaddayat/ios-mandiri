//
//  MovieReviewViewController.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import UIKit

class MovieReviewViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    @IBOutlet weak var messageStackView: UIStackView!
    @IBOutlet weak var messageLabel: UILabel!
    @IBOutlet weak var retryButton: UIButton!
    
    private let presenter: MovieReviewPresenterProtocol
    private let cellIdentifier = "MovieReviewTableViewCell"
    private var reviews: [MovieReviewModel] = []
    
    init(presenter: MovieReviewPresenterProtocol) {
        self.presenter = presenter
        super.init(nibName: "MovieReviewViewController", bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) is not supported")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Review Penonton"
        setupTableView()
        presenter.viewDidLoad()
    }
    
    @IBAction func retryTapped(_ sender: UIButton) {
        presenter.didTapRetry()
    }
    
    private func setupTableView() {
        tableView.register(UINib(nibName: cellIdentifier, bundle: nil), forCellReuseIdentifier: cellIdentifier)
        tableView.dataSource = self
        tableView.delegate = self
    }
}

extension MovieReviewViewController: MovieReviewViewProtocol {
    func render(_ state: MovieReviewState) {
        activityIndicator.stopAnimating()
        tableView.isHidden = true
        messageStackView.isHidden = true
        
        switch state {
        case .loading:
            activityIndicator.startAnimating()
        case .loaded(let reviews):
            self.reviews = reviews
            tableView.isHidden = false
            tableView.reloadData()
        case .empty:
            showMessage("Belum ada review.", canRetry: false)
        case .error(let message):
            showMessage(message, canRetry: true)
        }
    }
    
    func showNextPageLoading(_ isLoading: Bool) {
        guard isLoading else {
            tableView.tableFooterView = nil
            return
        }
        let indicator = UIActivityIndicatorView(style: .medium)
        indicator.frame.size.height = 50
        indicator.startAnimating()
        tableView.tableFooterView = indicator
    }
    
    func showNextPageError(_ message: String) {
        let alert = UIAlertController(title: "Gagal memuat review", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    private func showMessage(_ message: String, canRetry: Bool) {
        messageLabel.text = message
        retryButton.isHidden = !canRetry
        messageStackView.isHidden = false
    }
}

extension MovieReviewViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        reviews.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath)
        (cell as? MovieReviewTableViewCell)?.configure(with: reviews[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        presenter.willDisplayReview(at: indexPath.row)
    }
}
