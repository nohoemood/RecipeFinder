// SavedRecipeRecord+CoreDataProperties.swift by mac 03.12.2026 
//

public import Foundation
public import CoreData


public typealias SavedRecipeRecordCoreDataPropertiesSet = NSSet

extension SavedRecipeRecord {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<SavedRecipeRecord> {
        return NSFetchRequest<SavedRecipeRecord>(entityName: "SavedRecipeRecord")
    }

    @NSManaged public var id: String?
    @NSManaged public var name: String?
    @NSManaged public var category: String?
    @NSManaged public var area: String?
    @NSManaged public var country: String?
    @NSManaged public var instructions: String?
    @NSManaged public var pictureLink: String?
    @NSManaged public var youtubeLink: String?
    @NSManaged public var sourceLink: String?
    @NSManaged public var ingredients: NSOrderedSet?

}

extension SavedRecipeRecord : Identifiable {

}
