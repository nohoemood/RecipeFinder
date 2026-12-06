// IngredientRecord+CoreDataProperties.swift by mac 03.12.2026 
//

public import Foundation
public import CoreData


public typealias IngredientRecordCoreDataPropertiesSet = NSSet

extension IngredientRecord {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<IngredientRecord> {
        return NSFetchRequest<IngredientRecord>(entityName: "IngredientRecord")
    }

    @NSManaged public var id: String?
    @NSManaged public var pictureLink: String?
    @NSManaged public var ingredientDescription: String?
    @NSManaged public var name: String?
    @NSManaged public var recipe: SavedRecipeRecord?

}

extension IngredientRecord : Identifiable {

}
