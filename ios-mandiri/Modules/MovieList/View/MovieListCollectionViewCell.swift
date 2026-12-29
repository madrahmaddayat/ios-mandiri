//
//  MovieListCollectionViewCell.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import UIKit

class MovieListCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var ratingLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var bannerView: UIImageView!
    
    private var imageTask: Task<Void, Never>?
    
    override func prepareForReuse() {
        super.prepareForReuse()
        imageTask?.cancel()
        bannerView.image = nil
        titleLabel.text = nil
        ratingLabel.text = nil
    }
    
    func configure(with movie: MovieListModel) {
        titleLabel.text = movie.title
        ratingLabel.text = movie.rating.map { String(format: "%.1f", $0) } ?? "-"
        loadImage(from: movie.imageUrl)
    }
    
    private func loadImage(from url: URL?) {
        imageTask?.cancel()
        bannerView.image = UIImage(systemName: "film")
        guard let url else { return }
        
        imageTask = Task { [weak self] in
            guard let image = try? await ImageLoader.shared.loadImage(from: url),
                  !Task.isCancelled else { return }
            self?.bannerView.image = image
        }
    }

}
