//
//  UsersDataBase+CoreDataProperties copy.swift
//  Githubgenics
//
//  Created by Ali Fayed on 22/01/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import Foundation
import CoreData

extension UsersDataBase {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<UsersDataBase> {
        return NSFetchRequest<UsersDataBase>(entityName: Entities.usersEntity)
    }

    @NSManaged public var userName: String?
    @NSManaged public var userAvatar: String?
    @NSManaged public var userURL: String?

}
