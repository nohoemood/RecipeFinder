// IngredientRecord.swift by mac 03.12.2026

public import Foundation
public import CoreData

public typealias IngredientRecordCoreDataClassSet = NSSet
public typealias IngredientRecordCoreDataPropertiesSet = NSSet

@objc(IngredientRecord)
public class IngredientRecord: NSManagedObject, Identifiable {
    
    @nonobjc public class func fetchRequest() -> NSFetchRequest<IngredientRecord> {
        return NSFetchRequest<IngredientRecord>(entityName: "IngredientRecord")
    }

    // MARK: Property -
    @NSManaged public var id: String?
    
    @NSManaged public var ingredientDescription: String?
    @NSManaged public var name: String?

    @NSManaged public var pictureLink: String?
    
    // MARK: Relationships -
    @NSManaged public var recipe: SavedRecipeRecord?
}
