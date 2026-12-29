//
//  LoadingFooterView.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import UIKit

final class LoadingFooterView: UICollectionReusableView {
    static let identifier = "LoadingFooterView"

    @IBOutlet private weak var activityIndicator: UIActivityIndicatorView!

    func startAnimating() {
        activityIndicator.startAnimating()
    }
}
