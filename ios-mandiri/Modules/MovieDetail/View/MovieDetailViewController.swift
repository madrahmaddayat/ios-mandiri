//
//  MovieDetailViewController.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import UIKit

class MovieDetailViewController: UIViewController {

    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var bannerView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var ratingRuntimeLabel: UILabel!
    @IBOutlet weak var releaseDateLabel: UILabel!
    @IBOutlet weak var genreLabel: UILabel!
    @IBOutlet weak var trailerButton: UIButton!
    @IBOutlet weak var synopsisLabel: UILabel!
    @IBOutlet weak var overviewLabel: UILabel!
    @IBOutlet weak var reviewTitleLabel: UILabel!
    @IBOutlet weak var reviewCardView: UIView!
    @IBOutlet weak var emptyReviewLabel: UILabel!
    @IBOutlet weak var reviewButton: UIButton!
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    
    @IBOutlet weak var reviewContentLabel: UILabel!
    @IBOutlet weak var reviewRatingLabel: UILabel!
    @IBOutlet weak var reviewAuthorLabel: UILabel!
    @IBOutlet weak var messageStackView: UIStackView!
    
    @IBOutlet weak var retryButton: UIButton!
    @IBOutlet weak var messageLabel: UILabel!
    
    private let presenter: MovieDetailPresenterProtocol
    private var imageTask: Task<Void, Never>?

    init(presenter: MovieDetailPresenterProtocol) {
        self.presenter = presenter
        super.init(nibName: "MovieDetailViewController", bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) is not supported")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Detail Film"
        activityIndicator.hidesWhenStopped = true
        bannerView.backgroundColor = .secondarySystemBackground
        hideOptionalSections()
        presenter.viewDidLoad()
    }

    @IBAction func retryTapped(_ sender: UIButton) {
        presenter.didTapRetry()
    }

    @IBAction func reviewTapped(_ sender: UIButton) {
        presenter.didTapReview()
    }

    @IBAction func trailerTapped(_ sender: UIButton) {
        presenter.didTapTrailer()
    }

    private func hideOptionalSections() {
        trailerButton.isHidden = true
        reviewTitleLabel.isHidden = true
        reviewCardView.isHidden = true
        emptyReviewLabel.isHidden = true
        reviewButton.isHidden = true
    }
}

extension MovieDetailViewController: MovieDetailViewProtocol {
    func render(_ state: MovieDetailState) {
        activityIndicator.stopAnimating()
        scrollView.isHidden = true
        messageStackView.isHidden = true

        switch state {
        case .loading:
            activityIndicator.startAnimating()
        case .loaded(let movie):
            scrollView.isHidden = false
            showMovie(movie)
        case .error(let message):
            messageLabel.text = message
            messageStackView.isHidden = false
        }
    }

    func showTrailerButton() {
        trailerButton.isHidden = false
    }

    func renderReview(_ state: MovieDetailReviewState) {
        reviewTitleLabel.isHidden = false
        reviewTitleLabel.text = "Review Penonton"
        reviewCardView.isHidden = true
        emptyReviewLabel.isHidden = true
        reviewButton.isHidden = false

        switch state {
        case .loaded(let review, let total):
            reviewTitleLabel.text = "Review Penonton (\(total))"
            reviewAuthorLabel.text = review.author
            reviewRatingLabel.text = "⭐ \(review.rating)"
            reviewContentLabel.text = review.content
            reviewCardView.isHidden = false
        case .empty:
            emptyReviewLabel.isHidden = false
            reviewButton.isHidden = true
        case .error:
            break
        }
    }

    private func showMovie(_ movie: MovieDetailModel) {
        titleLabel.text = movie.title
        ratingRuntimeLabel.text = "⭐ \(movie.rating)  •  \(movie.runtime)"
        releaseDateLabel.text = movie.releaseDate
        genreLabel.text = movie.genres
        overviewLabel.text = movie.overview
        loadBanner(from: movie.imageUrl)
    }

    private func loadBanner(from url: URL?) {
        imageTask?.cancel()
        bannerView.image = nil
        guard let url else { return }

        imageTask = Task { [weak self] in
            guard let image = try? await ImageLoader.shared.loadImage(from: url),
                  !Task.isCancelled else { return }
            self?.bannerView.image = image
        }
    }
}
