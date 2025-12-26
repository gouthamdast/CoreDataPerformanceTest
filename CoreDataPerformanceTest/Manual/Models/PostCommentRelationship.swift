import Foundation
import CoreData

@objc(PostCommentRelationship)
public class PostCommentRelationship: NSManagedObject {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<PostCommentRelationship> {
        return NSFetchRequest<PostCommentRelationship>(entityName: "PostCommentRelationship")
    }

    @NSManaged public var id: UUID
    @NSManaged public var postID: UUID
    @NSManaged public var commentID: UUID
    @NSManaged public var createdAt: Date
}

extension PostCommentRelationship: Identifiable {

}
