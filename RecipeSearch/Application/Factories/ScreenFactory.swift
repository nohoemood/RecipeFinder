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
        let vc = WelcomeVC()
        return vc
    }
    
    // MARK: Feed -
    func makeFeedVC() -> FeedVC {
        let vm = FeedViewModel(repo: coreSavedRecipesRepo)
        let vc = FeedVC(viewModel: vm)
        
        return vc
    }
    
    // MARK: Saved -
    func makeSavedVC() -> SavedVC {
        return SavedVC()
    }
    
}
