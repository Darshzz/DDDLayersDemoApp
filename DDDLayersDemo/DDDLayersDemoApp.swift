//
//  DDDLayersDemoApp.swift
//  DDDLayersDemo
//
//  Created by Darshan Mothreja on 12/03/26.
//

import SwiftUI

@main
struct DDDLayersDemoApp: App {
    var body: some Scene {
        WindowGroup {
            UserListView(userViewModel: UserViewModel(userRepository: UserRepository(apiClient: LocalJsonClient())))
        }
    }
}
