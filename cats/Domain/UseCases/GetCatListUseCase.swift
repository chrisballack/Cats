//
//  GetCatListUseCase.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import Foundation

protocol GetCatListUseCaseProtocol {
    func execute(completion: @escaping (Result<[Cat], Error>) -> Void)
}

class GetCatListUseCase: GetCatListUseCaseProtocol {
    
    private let catRepository: CatRepositoryProtocol
    private let favoriteRepository: FavoriteRepositoryProtocol
    
    init(catRepository: CatRepositoryProtocol, 
         favoriteRepository: FavoriteRepositoryProtocol) {
        self.catRepository = catRepository
        self.favoriteRepository = favoriteRepository
    }
    
    func execute(completion: @escaping (Result<[Cat], Error>) -> Void) {
        catRepository.getCats { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .success(let cats):
                let enrichedCats = cats.map { cat -> Cat in
                    var mutableCat = cat
                    mutableCat.isLiked = self.favoriteRepository.isFavorite(name: cat.name) ? true : nil
                    return mutableCat
                }
                completion(.success(enrichedCats))
                
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}
