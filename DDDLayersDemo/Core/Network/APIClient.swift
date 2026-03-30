//
//  APIClient.swift
//  DDDLayersDemo
//
//  Created by Darshan Mothreja on 12/03/26.
//

import Foundation

protocol DataSourceProtocol {
    func fetch<T: Decodable>() async throws -> T
}

final class APIClient: DataSourceProtocol {
    
    typealias Model = Decodable
    
    func fetch<T: Decodable>() async throws -> T {
        let url = URL(string: "https://jsonplaceholder.typicode.com/posts")!
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw NetworkErrors.badServerResponse
        }
        
        return try JSONDecoder().decode(T.self, from: data)
    }
}
