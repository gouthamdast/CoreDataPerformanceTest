import Foundation
import CoreData

extension CDPost {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<CDPost> {
        return NSFetchRequest<CDPost>(entityName: "CDPost")
    }

    @NSManaged public var id: UUID
    @NSManaged public var title: String
    @NSManaged public var content: String
    @NSManaged public var createdAt: Date
    @NSManaged public var user: CDUser
    @NSManaged public var comments: NSSet?

}

// MARK: Generated accessors for comments
extension CDPost {

    @objc(addCommentsObject:)
    @NSManaged public func addToComments(_ value: CDComment)

    @objc(removeCommentsObject:)
    @NSManaged public func removeFromComments(_ value: CDComment)

    @objc(addComments:)
    @NSManaged public func addToComments(_ values: NSSet)

    @objc(removeComments:)
    @NSManaged public func removeFromComments(_ values: NSSet)

}

extension CDPost : Identifiable {

}
