//
//  UserRepository.swift
//  DDDLayersDemo
//
//  Created by Darshan Mothreja on 12/03/26.
//

protocol UserRepositoryProtocol {
    func getUsers() async throws -> [UserModel]
}

struct UserRepository: UserRepositoryProtocol {
    var apiClient: DataSourceProtocol
    
    init(apiClient: DataSourceProtocol) {
        self.apiClient = apiClient
    }
    
    
    func getUsers() async throws -> [UserModel] {
        do {
            let users: [UserModel] = try await apiClient.fetch()
            return users
        }catch {
            throw NetworkErrors.decodingError
        }
    }
    
//    func demo() async throws -> Task<[UserModel], Error> {
//        let task = Task {
//            do {
//                let users: [UserModel] = try await apiClient.fetch()
//                return users
//            }catch {
//                throw NetworkError.serverError
//            }
//            
//        }
//        
//        return task
//    }
}


