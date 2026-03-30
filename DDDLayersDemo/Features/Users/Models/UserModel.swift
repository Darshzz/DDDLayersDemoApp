//
//  UserModel.swift
//  DDDLayersDemo
//
//  Created by Darshan Mothreja on 12/03/26.
//

import Foundation

class UserModel: Decodable, Identifiable {
    let id: Int
    let title: String
    let body: String
    
    init(id: Int, title: String, body: String) {
        self.id = id
        self.title = title
        self.body = body
    }
}
