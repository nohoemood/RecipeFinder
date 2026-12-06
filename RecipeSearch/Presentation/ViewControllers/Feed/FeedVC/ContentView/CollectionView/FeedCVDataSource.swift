// DelegateCV.swift by mac 27.11.2026

import Foundation
import UIKit

final class FeedCVDataSource: NSObject, UICollectionViewDataSource {

    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return FeedCVSection.allCases.count
    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return FeedCVSection.allCases[section].items
    }

    // MARK: Cell -
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let section = FeedCVSection.allCases[indexPath.section]
        switch section {
        case .randomRecipe:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: FeedCVRandomCell.self.description(), for: indexPath) as! FeedCVRandomCell
            
            cell.configure()
            
            return cell
        case .savedRecipes:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: FeedCVSavedCell.self.description(), for: indexPath) as! FeedCVSavedCell
            
            cell.configure()
            
            return cell
        case .categories:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: FeedCVCategoryCell.self.description(), for: indexPath) as! FeedCVCategoryCell
            
            cell.configure()
            
            return cell
        }
    }
    
    // MARK: header -
    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {

        let header = collectionView.dequeueReusableSupplementaryView(ofKind: kind, withReuseIdentifier: FeedCVHeader.self.description(), for: indexPath) as! FeedCVHeader
        
        let section = FeedCVSection.allCases[indexPath.section]
        
        switch section {
        case .randomRecipe:
            header.configure(title: section.title)
        case .savedRecipes:
            header.configure(title: section.title)
        case .categories:
            header.configure(title: section.title)
        }
        
        return header
    }
}
