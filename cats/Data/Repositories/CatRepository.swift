//
//  CatRepository.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import Foundation

class CatRepository: CatRepositoryProtocol {
    
    private let remoteDataSource: CatRemoteDataSourceProtocol
    
    init(remoteDataSource: CatRemoteDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
    }
    
    func getCats(completion: @escaping (Result<[Cat], Error>) -> Void) {
        remoteDataSource.fetchCats { result in
            switch result {
            case .success(let catDTOs):
                let cats = catDTOs.compactMap { $0.toDomain() }
                completion(.success(cats))
                
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}
