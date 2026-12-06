// CoreDataStack.swift by mac 03.12.2026

import CoreData
import Foundation

final class CoreStack {
    // static let shared = CoreStack()
    
    private lazy var container: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "RecipeSearch")

        container.loadPersistentStores { _, error in
            if let error { fatalError("Failed to load Core Data store: \(error)") }
        }

        return container
    }()

    var viewContext: NSManagedObjectContext { container.viewContext }

    private let savedRecipes: [Recipe] = []
    
    init() { }
    
    // MARK: Functions -
    
}
