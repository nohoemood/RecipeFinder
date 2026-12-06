// Models.swift by mac 12.11.2026 

import Foundation

struct Ingredient: Identifiable {
    let id: UUID
    
    let name: String
    let description: String
    
    let pictureLink: String
}
