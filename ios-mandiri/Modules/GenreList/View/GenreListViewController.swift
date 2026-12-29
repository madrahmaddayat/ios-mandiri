//
//  GenreListViewController.swift
//  ios-mandiri
//
//  Created by Rahmad Hidayat on 28/12/26.
//

import UIKit

final class GenreListViewController: UIViewController {
    private let presenter: GenreListPresenterProtocol

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var loadingView: UIActivityIndicatorView!
    @IBOutlet weak var messageStackView: UIStackView!
    @IBOutlet weak var messageLabel: UILabel!

    private let cellIdentifier = "GenreListTableViewCell"
    private var genres: [GenreListModel] = []
    
    init(presenter: GenreListPresenterProtocol) {
        self.presenter = presenter
        super.init(nibName: "GenreListViewController", bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) is not supported")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Genre"
        loadingView.hidesWhenStopped = true
        setupTableView()
        presenter.viewDidLoad()
    }
    
    @IBAction func retryTapped(_ sender: Any) {
        presenter.didTapRetry()
    }
    
    private func setupTableView() {
        tableView.register(
            UINib(nibName: cellIdentifier, bundle: nil),
            forCellReuseIdentifier: cellIdentifier
        )
        tableView.rowHeight = 52
        tableView.dataSource = self
        tableView.delegate = self
    }
}

extension GenreListViewController: GenreListViewProtocol {
    func render(_ state: GenreListState) {
        loadingView.stopAnimating()
        tableView.isHidden = true
        messageStackView.isHidden = true

        switch state {
        case .loading:
            loadingView.startAnimating()
        case .loaded(let genres):
            self.genres = genres
            tableView.isHidden = false
            tableView.reloadData()
        case .empty:
            showMessage("Genre belum tersedia.")
        case .error(let message):
            showMessage(message)
        }
    }

    private func showMessage(_ message: String) {
        messageLabel.text = message
        messageStackView.isHidden = false
    }
}

extension GenreListViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        genres.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath)
        (cell as? GenreListTableViewCell)?.configure(with: genres[indexPath.row])
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        presenter.didSelectGenre(at: indexPath.row)
    }
}
