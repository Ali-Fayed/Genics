//
//  SearchHistory+CoreDataProperties.swift
//  Githubgenics
//
//  Created by Ali Fayed on 23/01/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import Foundation
import CoreData

extension SearchHistory {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<SearchHistory> {
        return NSFetchRequest<SearchHistory>(entityName: Entities.searchHistoryEntity)
    }

    @NSManaged public var keyword: String?

}
