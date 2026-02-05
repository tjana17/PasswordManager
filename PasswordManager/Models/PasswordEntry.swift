//
//  PasswordEntry.swift
//  PasswordManager
//
//  Created by Janarthanan Kannan on 05/02/26.
//

import Foundation

struct PasswordEntry: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var siteName: String
    var url: String
    var username: String
    var keychainKey: String
}
