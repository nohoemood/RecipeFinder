// FeedCVHeader.swift by mac 29.11.2026 

import Foundation
import UIKit

final class FeedCVHeader: UICollectionReusableView {

    private let titleLabel = Label(text: "Title",
                              font: AppFont.title2,
                              textColor: AppColor.Labels.primary!,
                              textAlignment: .left,
                              isMultiLine: false)

    // MARK: Init -
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: Functions -
    func configure(title: String) {
        titleLabel.text = title
    }
    
    private func setupUI() {
        addSubview(titleLabel)
        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
    
}
