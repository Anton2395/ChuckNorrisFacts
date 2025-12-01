//
//  ChuckNorrisStore.swift
//  ChuckNorrisFacts
//
//  Created by Toha Shilin on 30.11.25.
//
import Foundation
import RealmSwift

final class ChuckNorrisStorage {

    static let shared = ChuckNorrisStorage()
    private init() {}

    private let realm = try! Realm()

    // MARK: - Save Fact with categories
    func saveFact(_ fact: Fact) {

        let chuckFact = ChuckFact()
        chuckFact.id = fact.id
        chuckFact.value = fact.value
        
        // parse date
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss.SSSSSS"
        chuckFact.createdAt = formatter.date(from: fact.createdAt) ?? Date()

        try! realm.write {

            // Insert or update fact (no duplicates)
            realm.add(chuckFact, update: .modified)

            // --- CATEGORY HANDLING ---
            if fact.categories.isEmpty {
                attachFact(chuckFact, toCategory: "Other")
            } else {
                for cat in fact.categories {
                    attachFact(chuckFact, toCategory: cat)
                }
            }
        }
    }

    // MARK: - Attach fact to category (create category if missing)
    private func attachFact(_ fact: ChuckFact, toCategory name: String) {

        let cat = realm.object(ofType: Category.self, forPrimaryKey: name)
            ?? Category(value: ["name": name])

        if cat.realm == nil {
            realm.add(cat, update: .modified)
        }

        if !cat.facts.contains(where: { $0.id == fact.id }) {
            cat.facts.append(fact)
        }
    }

    // MARK: - Fetching
    func getAllFacts() -> [ChuckFact] {
        return Array(realm.objects(ChuckFact.self).sorted(byKeyPath: "createdAt", ascending: false))
    }

    func getAllCategories() -> [Category] {
        return Array(realm.objects(Category.self))
    }

    func getFacts(for category: Category) -> [ChuckFact] {
        return Array(category.facts.sorted(by: \.createdAt, ascending: false))
    }
}
