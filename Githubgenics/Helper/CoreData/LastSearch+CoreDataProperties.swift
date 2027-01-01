//
//  LastSearch+CoreDataProperties.swift
//  Githubgenics
//
//  Created by Ali Fayed on 24/01/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import Foundation
import CoreData

extension LastSearch {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<LastSearch> {
        return NSFetchRequest<LastSearch>(entityName: Entities.lastSearchEntity)
    }

    @NSManaged public var userName: String?
    @NSManaged public var userAvatar: String?
    @NSManaged public var userURL: String?

}
