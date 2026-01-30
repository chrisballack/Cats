//
//  GetFavoritesUseCase.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import Foundation

protocol GetFavoritesUseCaseProtocol {
    func execute() -> [Favorite]
}

class GetFavoritesUseCase: GetFavoritesUseCaseProtocol {
    
    private let favoriteRepository: FavoriteRepositoryProtocol
    
    init(favoriteRepository: FavoriteRepositoryProtocol) {
        self.favoriteRepository = favoriteRepository
    }
    
    func execute() -> [Favorite] {
        return favoriteRepository.getFavorites()
    }
}
