// FeedCVRandomCell.swift by mac 28.11.2026 

import Foundation
import UIKit

class FeedCVCategoryCell: UICollectionViewCell {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()
    }

    func configure() {
        contentView.backgroundColor = .systemRed
    }
    
    private func setupUI() {}
    
}

