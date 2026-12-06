// SavedRecipe.swift by mac 01.12.2026 

import Foundation

struct SavedRecipe: Identifiable {
    let id: UUID
    
    let name: String
    let category: String
    let area: String
    let country: String
    let instructions: String

    let ingredients: [Ingredient]
    let measures: [String]
    
    let pictureLink: String
    let youtubeLink: String
    let sourceLink: String
}
