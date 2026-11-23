// AppCoordinator.swift by mac 12.11.2026

import Foundation
import UIKit

class AppCoordinator: Coordinator {
    var navigationController: UINavigationController
    var childCoordinators: [Coordinator] = []
    var onFinish: (() -> Void)?
    
    var screenFactory: ScreenFactory

    // MARK: Init -
    init(navigationController: UINavigationController, screenFactory: ScreenFactory) {
        self.navigationController = navigationController
        self.screenFactory = screenFactory
    }

    func start() {
        showAuth()
    }
    
    // MARK: UserFlow -
    private func showAuth() {
        let authCoordinator = AuthCoordinator(navigationController: navigationController, screenFactory: screenFactory)
        
        authCoordinator.onFinish = { [weak self] in
            guard let strongSelf = self else { return }
            
            strongSelf.showFeed()
        }
        
        childCoordinators.append(authCoordinator)
        authCoordinator.start()
    }
    
    private func showFeed() {
        let feedCoordinator = FeedCoordinator(navigationController: navigationController, screenFactory: screenFactory)
        
        childCoordinators.append(feedCoordinator)
        feedCoordinator.start()
    }
}
