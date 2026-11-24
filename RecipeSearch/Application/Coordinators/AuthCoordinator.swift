// AuthCoordinator.swift by mac 13.11.2026 

import Foundation
import UIKit

class AuthCoordinator: Coordinator {
    
    var navigationController: UINavigationController
    var childCoordinators: [Coordinator] = []
    var onFinish: (() -> ())? = {}
    
    var screenFactory: ScreenFactory

    // MARK: Init -
    init(navigationController: UINavigationController, screenFactory: ScreenFactory) {
        self.navigationController = navigationController
        self.screenFactory = screenFactory
    }

    func start() {
        let welcomeVC = screenFactory.makeWelcomeVC()
        
        welcomeVC.onCreateAccount = {
            print("tapped - Create account\nPath: Application/Coordinators/AuthCoordinator\n")
        }
        
        welcomeVC.onLogIn = {
            print("tapped - Log in\nPath: Application/Coordinators/AuthCoordinator\n")
        }
        
        welcomeVC.onTryDemoAccount = { [weak self] in
            guard let strongSelf = self else { return }
            strongSelf.onFinish?()
        }
        
        navigationController.setViewControllers([welcomeVC], animated: true)
    }
}
