//
//  DatabaseClient.swift
//  DDDLayersDemo
//
//  Created by Darshan Mothreja on 12/03/26.
//

import Foundation

final class LocalJsonClient: DataSourceProtocol {
    
    func fetch<T:Decodable>() async throws -> T {
        guard let url = Bundle.main.url(forResource: "users", withExtension: "json") else {
            throw NetworkErrors.invalidData
        }
        
        do {
            let data = try Data(contentsOf: url)
            
            return try JSONDecoder().decode([UserModel].self, from: data) as! T
        }catch {
            throw NetworkErrors.decodingError
        }
    }
}
