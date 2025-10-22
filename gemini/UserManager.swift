//
//  UserManager.swift
//  gemini
//
//  Created by Pankaj Singh on 30/12/25.
//

import Foundation

class UserManager {
    
    static let shared = UserManager()
    
    private init() {}
    
    // Dummy credentials (you can change)
    private let validUsername = "admin"
    private let validPassword = "1234"
    
    func login(username: String, password: String) -> Bool {
        return username == validUsername && password == validPassword
    }
}

