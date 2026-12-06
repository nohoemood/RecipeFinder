// FeedVC.swift by mac 24.11.2026 

import Foundation
import UIKit

final class FeedVC: UIViewController {
        
    // MARK: LifeCircle -
    override func loadView() {
        super.loadView()
        self.view = createContentView()
    }

    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    // MARK: Functions -
    private func createContentView() -> UIView {
        let contentView = FeedContentView(frame: .zero)
        
        return contentView
    }
}
