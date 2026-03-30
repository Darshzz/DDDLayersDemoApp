//
//  UserViewModel.swift
//  DDDLayersDemo
//
//  Created by Darshan Mothreja on 12/03/26.
//


import Observation
import Foundation

@Observable
@MainActor
class UserViewModel {
    
    private let userRepository: UserRepositoryProtocol
    var users: [UserModel] = []
    var errorMessage: String?
    
    init(userRepository: UserRepositoryProtocol) {
        self.userRepository = userRepository
    }
    
    func fetchUsers() {
        Task {
            do {
                users = try await userRepository.getUsers()
            }catch {
                errorMessage = error.localizedDescription
            }
        }
    }
}
