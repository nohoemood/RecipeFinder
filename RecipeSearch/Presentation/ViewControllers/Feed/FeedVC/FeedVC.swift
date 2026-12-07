// FeedVC.swift by mac 24.11.2026 

import Foundation
import UIKit

final class FeedVC: UIViewController {
        
    // MARK: ViewModels -
    let viewModel: FeedViewModel
    
    // MARK: LifeCircle -
    init(viewModel: FeedViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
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
