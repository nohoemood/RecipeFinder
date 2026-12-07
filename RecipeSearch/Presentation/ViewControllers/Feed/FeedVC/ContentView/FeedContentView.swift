// ContentView.swift by mac 26.11.2026 

import Foundation
import UIKit

final class FeedContentView: UIView {
    
    private let tempLabel: UILabel = {
        let label = UILabel()
        
        label.backgroundColor = .systemGreen
        
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let collectionView = {
        let layout = FeedCVLayout.createLayout()
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
            
        cv.showsVerticalScrollIndicator = false
        cv.backgroundColor = .systemBackground
        cv.contentInset.top = 24
            
        cv.translatesAutoresizingMaskIntoConstraints = false
        return cv
    }()
    
    private let delegate = FeedCVDelegate()
    private let dataSource = FeedCVDataSource()
    
    // MARK: LifeCircly -
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: Functions -
    private func setupUI() {
        backgroundColor = AppColor.Background.primary

        registerCV()
        
        collectionView.delegate = delegate
        collectionView.dataSource = dataSource
        
        [tempLabel, collectionView].forEach { element in addSubview(element) }
        NSLayoutConstraint.activate([
            tempLabel.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            tempLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            tempLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            tempLabel.heightAnchor.constraint(equalToConstant: 44),
            
            collectionView.topAnchor.constraint(equalTo: tempLabel.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    
    private func registerCV() {
        // Headers
        collectionView.register(FeedCVHeader.self, forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: FeedCVHeader.self.description())
        
        // Cells
        collectionView.register(FeedCVRandomCell.self, forCellWithReuseIdentifier: FeedCVRandomCell.self.description())
        collectionView.register(FeedCVSavedCell.self, forCellWithReuseIdentifier: FeedCVSavedCell.self.description())
        collectionView.register(FeedCVCategoryCell.self, forCellWithReuseIdentifier: FeedCVCategoryCell.self.description())
    }
}


