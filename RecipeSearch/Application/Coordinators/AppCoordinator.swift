// AppCoordinator.swift by mac 12.11.2026

import Foundation
import UIKit

class AppCoordinator: NSObject, Coordinator {
    
    private let tabBarDelegate = TabBarDelegate()
    
    private let screenFactory: ScreenFactory
    private let preferences: AppPreferences
    private let window: UIWindow
    
    var childCoordinators: [Coordinator] = []
    var onFinish: (() -> Void)?
    
    // MARK: Init -
    init(screenFactory: ScreenFactory, preferences: AppPreferences, window: UIWindow) {
        self.screenFactory = screenFactory
        self.preferences = preferences
        self.window = window
        
        self.preferences.disableDemoMode()
        
        super.init()
    }

    // MARK: Start -
    func start() {
        let feedNC = UINavigationController()
        let savedNC = UINavigationController()

        let preferences = preferences.isDemoModeEnabled

        if preferences == false {
            showAuth()
        } else {
            tabBarDelegate.didSelect = { [weak self] in
                guard let strongSelf = self else { return }
                strongSelf.showSaved(navigationController: savedNC)
            }
            showFeed(navigationController: feedNC)
            
            let tabBar = screenFactory.makeTabBar(feedNC: feedNC, savedNC: savedNC, delegate: tabBarDelegate)
            
            UIView.transition(with: window, duration: 0.25, options: .transitionCrossDissolve) {
                self.window.rootViewController = tabBar
            }
        }
    }
    
    // MARK: Auth -
    private func showAuth() {
        let authNC = UINavigationController()
        let authCoordinator = AuthCoordinator(navigationController: authNC, screenFactory: screenFactory)
        
        authCoordinator.onFinish = { [weak self] in
            guard let strongSelf = self else { return }
            
            strongSelf.preferences.enableDemoMode()
            print("Log in as a 'Demo account'")
            
            strongSelf.start()
        }
        
        childCoordinators.append(authCoordinator)
        authCoordinator.start()
        
        window.rootViewController = authNC
    }
    
    // MARK: Feed -
    private func showFeed(navigationController: UINavigationController) {
        let feedNC = navigationController
        let feedCoordinator = FeedCoordinator(navigationController: feedNC, screenFactory: screenFactory)
        
        childCoordinators.append(feedCoordinator)
        feedCoordinator.start()
    }
    
    // MARK: Saved -
    private func showSaved(navigationController: UINavigationController) {
        guard !childCoordinators.contains(where: { $0 is SavedCoordinator }) else { return }

        let coordinator = SavedCoordinator(navigationController: navigationController, screenFactory: screenFactory)

        childCoordinators.append(coordinator)
        coordinator.start()
    }
}
