//
//  FavoriteRepository.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import Foundation

class FavoriteRepository: FavoriteRepositoryProtocol {
    
    private let localDataSource: FavoriteLocalDataSourceProtocol
    
    init(localDataSource: FavoriteLocalDataSourceProtocol) {
        self.localDataSource = localDataSource
    }
    
    func saveFavorite(_ favorite: Favorite) -> Bool {
        return localDataSource.saveFavorite(
            name: favorite.name,
            isLike: favorite.isLike,
            date: favorite.date,
            imageURL: favorite.imageURL
        )
    }
    
    func deleteFavorite(name: String) -> Bool {
        return localDataSource.deleteFavorite(name: name)
    }
    
    func getFavorites() -> [Favorite] {
        let localFavorites = localDataSource.getAllFavorites()
        return localFavorites
    }
    
    func isFavorite(name: String) -> Bool {
        return localDataSource.checkIfFavorite(name: name)
    }
}
