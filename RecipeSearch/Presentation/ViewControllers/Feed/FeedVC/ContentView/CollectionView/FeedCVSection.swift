// File.swift by mac 28.11.2026 

import Foundation
import UIKit

enum FeedCVSection: Int, CaseIterable {
    case randomRecipe
    case savedRecipes
    case categories

    var title: String {
        switch self {
        case .randomRecipe: return "Random recipe"
        case .savedRecipes: return "Saved recipes"
        case .categories: return "Categories"
        }
    }
    
    var items: Int {
        switch self {
        case .randomRecipe: return 1
        case .savedRecipes: return 3
        case .categories: return 6
        }
    }
}
