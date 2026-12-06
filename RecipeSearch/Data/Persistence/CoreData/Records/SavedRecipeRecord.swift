// SavedRecipeRecord.swift by mac 03.12.2026

public import Foundation
public import CoreData

public typealias SavedRecipeRecordCoreDataClassSet = NSSet
public typealias SavedRecipeRecordCoreDataPropertiesSet = NSSet

@objc(SavedRecipeRecord)
public class SavedRecipeRecord: NSManagedObject, Identifiable {
    
    @nonobjc public class func fetchRequest() -> NSFetchRequest<SavedRecipeRecord> {
        return NSFetchRequest<SavedRecipeRecord>(entityName: "SavedRecipeRecord")
    }

    // MARK: Properties -
    @NSManaged public var id: String?
    
    @NSManaged public var name: String?
    @NSManaged public var category: String?
    @NSManaged public var area: String?
    @NSManaged public var country: String?
    @NSManaged public var instructions: String?

    @NSManaged public var pictureLink: String?
    @NSManaged public var youtubeLink: String?
    @NSManaged public var sourceLink: String?

    @NSManaged public var measures: [String]?
    
    // MARK: Relationships -
    @NSManaged public var ingredients: NSOrderedSet?
}
