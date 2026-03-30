//
//  NetworkErrors.swift
//  DDDLayersDemo
//
//  Created by Darshan Mothreja on 12/03/26.
//

enum NetworkErrors: Error {
    case noData
    case invalidData
    case decodingError
    case serverError
    case badServerResponse
}
