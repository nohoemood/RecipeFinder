// CoreDataSavedRecipesRepository.swift by mac 06.12.2026

import CoreData
import Foundation

class CoreSavedRecipesRepo {
    private let context: NSManagedObjectContext

    private var savedRecipes: [SavedRecipeRecord] = []

    init(context: NSManagedObjectContext) {
        self.context = context
    }

    // MARK: Functions -
    /// Fetch
    func fetchAllSavedRecipes() {
        let request = SavedRecipeRecord.fetchRequest()
        if let savedRecipes = try? context.fetch(request) {
            self.savedRecipes = savedRecipes
        }
    }

    /// Add
    func addSavedRecipe(
        id: String,
        name: String,
        category: String,
        area: String,
        country: String,
        instructions: String,
        pictureLink: String,
        youtubeLink: String,
        sourceLink: String,
        measures: [String],
        ingredients: [IngredientRecord]
    ) throws {
        let newRecipe = SavedRecipeRecord(context: context)

        newRecipe.id = id
        newRecipe.name = name
        newRecipe.category = category
        newRecipe.area = area
        newRecipe.country = country
        newRecipe.instructions = instructions
        newRecipe.pictureLink = pictureLink
        newRecipe.youtubeLink = youtubeLink
        newRecipe.sourceLink = sourceLink
        newRecipe.measures = measures
        newRecipe.ingredients = NSOrderedSet(array: ingredients)

        try context.save()

        fetchAllSavedRecipes()
    }

    /// Delete
    func deleteSavedRecipe(id: String) throws {
        let request = SavedRecipeRecord.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id)

        let records = try context.fetch(request)
        guard !records.isEmpty else { return }

        for record in records {
            context.delete(record)
        }

        try context.save()
        fetchAllSavedRecipes()
    }
}
