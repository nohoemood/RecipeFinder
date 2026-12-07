// FeedViewModel.swift by mac 07.12.2026 

import Foundation

class FeedViewModel {
    let coreSavedRecipesRepo: CoreSavedRecipesRepo
    
    init(repo: CoreSavedRecipesRepo) {
        self.coreSavedRecipesRepo = repo
    }
}
