//
//  MovieReviewTableViewCell.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import UIKit

class MovieReviewTableViewCell: UITableViewCell {

    @IBOutlet weak var authorLabel: UILabel!
    @IBOutlet weak var ratingLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var contentLabel: UILabel!

    func configure(with review: MovieReviewModel) {
        authorLabel.text = review.author
        ratingLabel.text = "⭐ \(review.rating)"
        dateLabel.text = review.date
        contentLabel.text = review.content
    }
}
