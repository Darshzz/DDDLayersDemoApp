//
//  ContentView.swift
//  DDDLayersDemo
//
//  Created by Darshan Mothreja on 12/03/26.
//

import SwiftUI

struct UserListView: View {
    
    @State private var userViewModel: UserViewModel
    
    init(userViewModel: UserViewModel) {
        self.userViewModel = userViewModel
    }
    
    var body: some View {
        List(userViewModel.users, id: \.id) { user in
            UserDetailRowView(user: user)
        }
        .onAppear {
            userViewModel.fetchUsers()
        }
    }
}

#Preview {
    UserListView(userViewModel: .init(userRepository: UserRepository(apiClient: LocalJsonClient())))
}
