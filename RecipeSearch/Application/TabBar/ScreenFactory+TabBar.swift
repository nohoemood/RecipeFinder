// ScreenFactory+TabBar.swift.swift by mac 24.11.2026 

import Foundation
import UIKit

extension ScreenFactory {
    
    func makeTabBar(feedNC: UINavigationController, savedNC: UINavigationController, delegate: UITabBarControllerDelegate) -> UITabBarController {
        let feedTab = UITab(
            title: "Feed",
            image: UIImage(named: "TabBar/feed"),
            identifier: "feed"
        ) { _ in feedNC }

        let savedTab = UITab(
            title: "Saved",
            image: UIImage(systemName: "book.pages.fill"),
            identifier: "saved"
        ) { _ in savedNC }

        let tabBarController = UITabBarController()
        tabBarController.tabs = [feedTab, savedTab]
        tabBarController.selectedTab = feedTab
        tabBarController.delegate = delegate
        tabBarController.tabBar.tintColor = UIColor(named: "AccentColor")

        return tabBarController
    }
}
