// SavedCoordinator.swift by mac 24.11.2026 

import Foundation
import UIKit

class SavedCoordinator: Coordinator {
    
    private let navigationController: UINavigationController
    private let screenFactory: ScreenFactory
    
    var childCoordinators: [Coordinator] = []
    
    var onFinish: (() -> Void)?
    
    // MARK: Init -
    init(navigationController: UINavigationController, screenFactory: ScreenFactory) {
        self.navigationController = navigationController
        self.screenFactory = screenFactory
    }
    
    func start() {
        let savedViewController = screenFactory.makeSavedVC()
        
        navigationController.setViewControllers([savedViewController], animated: false)
    }
    
}
