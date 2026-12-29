//
//  MovieListViewController.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import UIKit

class MovieListViewController: UIViewController {

    @IBOutlet weak var messageStackView: UIStackView!
    @IBOutlet weak var buttonRetry: UIButton!
    @IBOutlet weak var messageLabel: UILabel!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    @IBOutlet weak var collectionView: UICollectionView!
    
    private let presenter: MovieListPresenterProtocol
    private let cellIdentifier = "MovieListCollectionViewCell"
    private var movies: [MovieListModel] = []
    
    init(presenter: MovieListPresenterProtocol) {
        self.presenter = presenter
        super.init(nibName: "MovieListViewController", bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) is not supported")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = presenter.title
        activityIndicator.hidesWhenStopped = true
        setupCollectionView()
        presenter.viewDidLoad()
    }
    
    
    @IBAction func retry(_ sender: Any) {
        presenter.didTapRetry()
    }
    
    private func setupCollectionView() {
        collectionView.register(
            UINib(nibName: cellIdentifier, bundle: nil),
            forCellWithReuseIdentifier: cellIdentifier
        )
        collectionView.register(
            UINib(nibName: LoadingFooterView.identifier, bundle: nil),
            forSupplementaryViewOfKind: UICollectionView.elementKindSectionFooter,
            withReuseIdentifier: LoadingFooterView.identifier
        )
        collectionView.dataSource = self
        collectionView.delegate = self
    }
}

extension MovieListViewController: MovieListViewProtocol {
    func render(_ state: MovieListState) {
        activityIndicator.stopAnimating()
        collectionView.isHidden = true
        messageStackView.isHidden = true

        switch state {
        case .loading:
            activityIndicator.startAnimating()
        case .loaded(let movies):
            self.movies = movies
            collectionView.isHidden = false
            collectionView.reloadData()
        case .empty:
            showMessage("Film belum tersedia.")
        case .error(let message):
            showMessage(message)
        }
    }

    func showNextPageLoading(_ isLoading: Bool) {
        let layout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout
        layout?.footerReferenceSize = CGSize(width: 0, height: isLoading ? 50 : 0)
    }

    func showNextPageError(_ message: String) {
        let alert = UIAlertController(title: "Gagal memuat film", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    private func showMessage(_ message: String) {
        messageLabel.text = message
        messageStackView.isHidden = false
    }
}


extension MovieListViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        movies.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: cellIdentifier, for: indexPath)
        (cell as? MovieListCollectionViewCell)?.configure(with: movies[indexPath.item])
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        let footer = collectionView.dequeueReusableSupplementaryView(
            ofKind: kind,
            withReuseIdentifier: LoadingFooterView.identifier,
            for: indexPath
        )
        (footer as? LoadingFooterView)?.startAnimating()
        return footer
    }

    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        presenter.willDisplayMovie(at: indexPath.item)
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        presenter.didSelectMovie(at: indexPath.item)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = floor((collectionView.bounds.width - 32) / 2)
        let imageHeight = width * 9 / 16
        return CGSize(width: width, height: ceil(imageHeight + 50))
    }
}
