// ScreenFactory.swift by mac 14.11.2026 

import Foundation
import UIKit

class ScreenFactory {
    
    // MARK: Auth -
    func makeWelcomeVC() -> WelcomeVC {
        return WelcomeVC()
    }
    
    // MARK: Feed -
    func makeFeedVC() -> FeedVC {
        return FeedVC()
    }
    
    // MARK: Saved -
    func makeSavedVC() -> SavedVC {
        return SavedVC()
    }
    
}
