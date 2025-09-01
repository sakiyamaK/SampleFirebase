//
//  User.swift
//  SampleFirebase
//
//  Created by sakiyamaK on 2025/08/31.
//

import SwiftUI
import SwiftData

@Model
final class ServiceUser {
    var id: String
    var name: String?
    var email: String?

    init(id: String, name: String?, email: String?) {
        self.id = id
        self.name = name
        self.email = email
    }
}
