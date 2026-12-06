// ScreenFactory.swift by mac 14.11.2026 

import Foundation
import UIKit

class ScreenFactory {
    
    public let coreSavedRecipesRepo: CoreSavedRecipesRepo
    
    init(coreSavedRecipesRepo: CoreSavedRecipesRepo) {
        self.coreSavedRecipesRepo = coreSavedRecipesRepo
    }
    
    // MARK: Auth -
    func makeWelcomeVC() -> WelcomeVC {
        let vc = WelcomeVC(coreSavedRecipesRepo: coreSavedRecipesRepo)
        return vc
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
