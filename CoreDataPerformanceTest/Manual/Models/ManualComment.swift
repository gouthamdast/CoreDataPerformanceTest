import Foundation
import CoreData

@objc(ManualComment)
public class ManualComment: NSManagedObject {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<ManualComment> {
        return NSFetchRequest<ManualComment>(entityName: "ManualComment")
    }

    @NSManaged public var id: UUID
    @NSManaged public var text: String
    @NSManaged public var createdAt: Date
    @NSManaged public var postID: UUID  // Manual foreign key
}

extension ManualComment: Identifiable {

}
