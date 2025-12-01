//
//  Models.swift
//  ChuckNorrisFacts
//
//  Created by Toha Shilin on 30.11.25.
//
import Foundation
import UIKit
import RealmSwift

class Fact: Codable {
    var categories: [String]
    var createdAt: String
    var value: String
    var id: String
    
    enum CodingKeys: String, CodingKey {
        case categories
        case createdAt = "created_at"
        case value
        case id
    }
}

final class ChuckFact: Object {
    @Persisted var createdAt: Date = Date()
    @Persisted var value: String = ""
    @Persisted(primaryKey: true) var id: String = ""
}

final class Category: Object {
    @Persisted(primaryKey: true) var name: String = ""
    @Persisted var facts: List<ChuckFact>
}
