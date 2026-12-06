// DelegateCV.swift by mac 27.11.2026 

import Foundation
import UIKit

final class FeedCVDelegate: NSObject, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        collectionView.deselectItem(at: indexPath, animated: true)
        
        print("Tapped item: \(indexPath.item) | on section: \(indexPath.section)")
    }
    
}
