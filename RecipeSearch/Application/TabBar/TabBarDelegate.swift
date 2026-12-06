// TabBarDelegate.swift by mac 24.11.2026 

import Foundation
import UIKit

class TabBarDelegate: NSObject, UITabBarControllerDelegate {

    var didSelect: ((String) -> Void)?
    
    func tabBarController(_ tabBarController: UITabBarController, didSelectTab selectedTab: UITab, previousTab: UITab?) {
        didSelect?(selectedTab.identifier)
    }
}

