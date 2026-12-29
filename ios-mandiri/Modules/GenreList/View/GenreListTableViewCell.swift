//
//  GenreListTableViewCell.swift
//  ios-mandiri
//
//  Created by Rahmad Hidayat on 28/12/26.
//

import UIKit

class GenreListTableViewCell: UITableViewCell {

    @IBOutlet weak var nameLabel: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        nameLabel.text = nil
    }
    
    func configure(with genre: GenreListModel) {
        nameLabel.text = genre.name
    }
    
}
