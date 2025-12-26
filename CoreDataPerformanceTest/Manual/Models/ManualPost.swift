import Foundation
import CoreData

@objc(ManualPost)
public class ManualPost: NSManagedObject {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<ManualPost> {
        return NSFetchRequest<ManualPost>(entityName: "ManualPost")
    }

    @NSManaged public var id: UUID
    @NSManaged public var title: String
    @NSManaged public var content: String
    @NSManaged public var createdAt: Date
    @NSManaged public var userID: UUID  // Manual foreign key
}

extension ManualPost: Identifiable {

}
