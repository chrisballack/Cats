//
//  CatRemoteDataSource.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import Foundation
import Alamofire

protocol CatRemoteDataSourceProtocol {
    func fetchCats(completion: @escaping (Result<[CatDTO], Error>) -> Void)
}

class CatRemoteDataSource: CatRemoteDataSourceProtocol {
    
    private let baseURL: String
    private let endpoint: String
    
    init(baseURL: String, endpoint: String) {
        self.baseURL = baseURL
        self.endpoint = endpoint
    }
    
    func fetchCats(completion: @escaping (Result<[CatDTO], Error>) -> Void) {
        let fullURL = baseURL + endpoint
        
        AF.request(fullURL, method: .get).responseData { response in
            switch response.result {
            case .success(let data):
                
                do {
                    let cats = try JSONDecoder().decode([CatDTO].self, from: data)
                    completion(.success(cats))
                } catch {
                    completion(.failure(error))
                }
                
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}

enum APIError: Error {
    case invalidResponse
    case decodingError
    case networkError(Error)
}
