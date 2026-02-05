//
//  PasswordListViewModel.swift
//  PasswordManager
//
//  Created by Janarthanan Kannan on 05/02/26.
//

import Foundation
internal import Combine

final class PasswordListViewModel: ObservableObject {
    @Published var entries: [PasswordEntry] = []
    @Published var selectedEntry: PasswordEntry?
    
    func add(entry: PasswordEntry, password: String) {
        try? KeychainService.save(password: password, for: entry.keychainKey)
        entries.append(entry)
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
