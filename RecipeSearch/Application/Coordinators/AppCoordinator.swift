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
        
        // Test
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
            tabBarDelegate.didSelect = { [weak self] identifier in
                guard identifier == ScreenFactory.savedTabIdentifier else { return }
                self?.showSaved(navigationController: savedNC)
            }
            showFeed(navigationController: feedNC)
            
            let tabBar = screenFactory.makeTabBar(feedNC: feedNC, savedNC: savedNC, delegate: tabBarDelegate)
            
            showMainTabs(tabBar)
        }
    }

    private func showMainTabs(_ tabBar: UITabBarController) {
        guard window.isKeyWindow,
              window.rootViewController != nil,
              !UIAccessibility.isReduceMotionEnabled,
              let snapshot = window.snapshotView(afterScreenUpdates: false)
        else {
            window.rootViewController = tabBar
            return
        }

        UIView.performWithoutAnimation {
            window.rootViewController = tabBar
            window.layoutIfNeeded()

            snapshot.frame = window.bounds
            snapshot.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            snapshot.isUserInteractionEnabled = false
            window.addSubview(snapshot)
        }

        UIView.animate(withDuration: 0.25) {
            snapshot.alpha = 0
        } completion: { _ in
            snapshot.removeFromSuperview()
        }
    }
    
    // MARK: Auth -
    private func showAuth() {
        let authNC = UINavigationController()
        let authCoordinator = AuthCoordinator(navigationController: authNC, screenFactory: screenFactory)
        
        authCoordinator.onFinish = { [weak self, weak authCoordinator] in
            guard let self, let authCoordinator else { return }

            self.preferences.enableDemoMode()
            print("Log in as a 'Demo account'")

            self.childCoordinators.removeAll { $0 === authCoordinator }
            self.start()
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
