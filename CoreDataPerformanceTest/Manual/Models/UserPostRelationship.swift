import Foundation
import CoreData

@objc(UserPostRelationship)
public class UserPostRelationship: NSManagedObject {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<UserPostRelationship> {
        return NSFetchRequest<UserPostRelationship>(entityName: "UserPostRelationship")
    }

    @NSManaged public var id: UUID
    @NSManaged public var userID: UUID
    @NSManaged public var postID: UUID
    @NSManaged public var createdAt: Date
}

extension UserPostRelationship: Identifiable {

}
