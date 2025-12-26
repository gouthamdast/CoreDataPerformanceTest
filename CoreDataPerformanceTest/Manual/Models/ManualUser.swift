import Foundation
import CoreData

@objc(ManualUser)
public class ManualUser: NSManagedObject {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<ManualUser> {
        return NSFetchRequest<ManualUser>(entityName: "ManualUser")
    }

    @NSManaged public var id: UUID
    @NSManaged public var name: String
    @NSManaged public var email: String
    @NSManaged public var createdAt: Date
}

extension ManualUser: Identifiable {

}
