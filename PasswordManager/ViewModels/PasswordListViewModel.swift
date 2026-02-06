//
//  PasswordListViewModel.swift
//  PasswordManager
//
//  Created by Janarthanan Kannan on 05/02/26.
//

import Foundation
internal import Combine
import CoreData

final class PasswordListViewModel: ObservableObject {
    @Published var entries: [PasswordEntry] = []
    @Published var selectedEntry: PasswordEntry?
    private let container: NSPersistentContainer
    
    init() {
        container = NSPersistentContainer(name: "PasswordStore")
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Core Data Failed: \(error)")
            }
        }
        fetchEntries()
    }
    
    private func fetchEntries() {
        let request = NSFetchRequest<NSManagedObject>(entityName: "CDPassword")
        let results = (try? container.viewContext.fetch(request)) ?? []
        entries = results.compactMap { obj in
            guard
                let id = obj.value(forKey: "id") as? UUID,
                let siteName = obj.value(forKey: "siteName") as? String,
                let url = obj.value(forKey: "url") as? String,
                let username = obj.value(forKey: "username") as? String,
                let keychainKey = obj.value(forKey: "keychainKey") as? String
            else { return nil }
            return PasswordEntry(id: id, siteName: siteName, url: url, username: username, keychainKey: keychainKey)
        }
    }
    
    func add(entry: PasswordEntry, password: String) {
        let context = container.viewContext
        let entity = NSEntityDescription.entity(forEntityName: "CDPassword", in: context)!
        let obj = NSManagedObject(entity: entity, insertInto: context)
        obj.setValue(entry.id, forKey: "id")
        obj.setValue(entry.siteName, forKey: "siteName")
        obj.setValue(entry.url, forKey: "url")
        obj.setValue(entry.username, forKey: "username")
        obj.setValue(entry.keychainKey, forKey: "keychainKey")
        try? context.save()
        try? KeychainService.save(password: password, for: entry.keychainKey)
        fetchEntries()
    }
    
    func importCSV(url: URL) {
        guard let content = try? String(contentsOf: url) else { return }
        let rows = content.split(separator: "\n")
        
        for row in rows.dropFirst() {
            let cols = row.split(separator: ",")
            if cols.count >= 4 {
                let entry = PasswordEntry(
                    id: UUID(),
                    siteName: String(cols[0]),
                    url: String(cols[1]),
                    username: String(cols[2]),
                    keychainKey: UUID().uuidString)
                add(entry: entry, password: String(cols[3]))
            }
        }
    }
}
