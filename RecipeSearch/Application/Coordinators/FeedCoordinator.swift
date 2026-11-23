// FeedCoordinator.swift by mac 24.11.2026 

import Foundation
import UIKit

class FeedCoordinator: Coordinator {
    let navigationController: UINavigationController
    var childCoordinators: [Coordinator] = []
    var onFinish: (() -> Void)?
    
    var screenFactory: ScreenFactory
    
    init(navigationController: UINavigationController, screenFactory: ScreenFactory) {
        self.navigationController = navigationController
        self.screenFactory = screenFactory
    }
    
    func start() {
        let feedViewController = screenFactory.makeFeedVC()
        
        navigationController.setViewControllers([feedViewController], animated: false)
    }
}
