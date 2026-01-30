//
//  CatRepositoryProtocol.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import Foundation

protocol CatRepositoryProtocol {
    func getCats(completion: @escaping (Result<[Cat], Error>) -> Void)
}

protocol FavoriteRepositoryProtocol {
    func saveFavorite(_ favorite: Favorite) -> Bool
    func deleteFavorite(name: String) -> Bool
    func getFavorites() -> [Favorite]
    func isFavorite(name: String) -> Bool
}
