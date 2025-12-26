import Foundation
import CoreData

extension CDUser {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<CDUser> {
        return NSFetchRequest<CDUser>(entityName: "CDUser")
    }

    @NSManaged public var id: UUID
    @NSManaged public var name: String
    @NSManaged public var email: String
    @NSManaged public var createdAt: Date
    @NSManaged public var posts: NSSet?

}

// MARK: Generated accessors for posts
extension CDUser {

    @objc(addPostsObject:)
    @NSManaged public func addToPosts(_ value: CDPost)

    @objc(removePostsObject:)
    @NSManaged public func removeFromPosts(_ value: CDPost)

    @objc(addPosts:)
    @NSManaged public func addToPosts(_ values: NSSet)

    @objc(removePosts:)
    @NSManaged public func removeFromPosts(_ values: NSSet)

}

extension CDUser : Identifiable {

}
