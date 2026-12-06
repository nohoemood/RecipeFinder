// CVLayout.swift by mac 27.11.2026

import Foundation
import UIKit

enum FeedCVLayout {

    static func createLayout() -> UICollectionViewLayout {
        let configuration = UICollectionViewCompositionalLayoutConfiguration()
        configuration.interSectionSpacing = 24

        let compositionalLayout = UICollectionViewCompositionalLayout(
            sectionProvider: { index, _ in
                guard let section = FeedCVSection(rawValue: index) else { return nil }
                return getSectionFor(section: section)
            }, configuration: configuration
        )
        
        return compositionalLayout
    }

    private static func getSectionFor(section: FeedCVSection) -> NSCollectionLayoutSection {
        switch section {
        case .randomRecipe:
            return createRandomSection()
        case .savedRecipes:
            return createSavedSection()
        case .categories:
            return createCategorySection()
        }
    }

    // MARK: Header -
    private static func createHeader() -> NSCollectionLayoutBoundarySupplementaryItem {
        let supplementarySize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .absolute(28))

        return NSCollectionLayoutBoundarySupplementaryItem(layoutSize: supplementarySize, elementKind: UICollectionView.elementKindSectionHeader, alignment: .top)
    }

    // MARK: Random section -
    private static func createRandomSection() -> NSCollectionLayoutSection {
        // Item -
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .fractionalHeight(1.0))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)

        // Row -
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: .init(widthDimension: .fractionalWidth(1.0), heightDimension: .absolute(180)), subitems: [item])

        let section = NSCollectionLayoutSection(group: group)
        section.contentInsets = .init(top: 10, leading: 16, bottom: 0, trailing: 16)

        let header = createHeader()
        section.boundarySupplementaryItems = [header]

        return section
    }

    // MARK: Saved section -
    private static func createSavedSection() -> NSCollectionLayoutSection {
        // Item -
        let item = NSCollectionLayoutItem(layoutSize: .init(widthDimension: .fractionalWidth(1.0), heightDimension: .fractionalHeight(1.0)))

        let group = NSCollectionLayoutGroup.horizontal(layoutSize: .init(widthDimension: .absolute(177), heightDimension: .absolute(230)), subitems: [item])

        // final set up -
        let section = NSCollectionLayoutSection(group: group)
        section.orthogonalScrollingBehavior = .continuous
        section.interGroupSpacing = 16
        section.contentInsets = NSDirectionalEdgeInsets(top: 10, leading: 16, bottom: 0, trailing: 16)

        let header = createHeader()
        section.boundarySupplementaryItems = [header]

        return section
    }

    // MARK: Category section -
    private static func createCategorySection() -> NSCollectionLayoutSection {
        // Item -
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0 / 3.0), heightDimension: .fractionalHeight(1.0))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)

        // Row -
        let rowSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .absolute(126))
        let row = NSCollectionLayoutGroup.horizontal(layoutSize: rowSize, repeatingSubitem: item, count: 3)
        row.interItemSpacing = .fixed(16)

        // final set up -
        let section = NSCollectionLayoutSection(group: row)
        section.interGroupSpacing = 16
        section.contentInsets = NSDirectionalEdgeInsets(top: 10, leading: 16, bottom: 0, trailing: 16)

        let header = createHeader()
        section.boundarySupplementaryItems = [header]

        return section
    }
}
