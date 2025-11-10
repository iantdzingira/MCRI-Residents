//
//  User.swift
//  MCResIdents
//
//  Created by Ian. T. Dzingira on 10/23/25.
//


import SwiftUI
import Combine

struct User: Identifiable {
    let id = UUID()
    let username: String
    let email: String
    let passwordHash: String
}

class UserStore: ObservableObject {
    @Published var users: [User] = []
    
    func addUser(username: String, email: String, password: String) {
        let newUser = User(username: username, email: email, passwordHash: password)
        users.append(newUser)
        print("New user signed up: \(username). Total users: \(users.count)")
    }
}
