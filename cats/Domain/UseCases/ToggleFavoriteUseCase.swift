//
//  ToggleFavoriteUseCase.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import Foundation

protocol ToggleFavoriteUseCaseProtocol {
    func canAddMoreFavorites() -> Bool
    func execute(catName: String, isLike: Bool,Image: String) -> Bool
    func removeFavorite(catName: String) -> Bool
}

class ToggleFavoriteUseCase: ToggleFavoriteUseCaseProtocol {
    private let favoriteRepository: FavoriteRepositoryProtocol
    private let securityService: SecurityServiceProtocol

    init(
        favoriteRepository: FavoriteRepositoryProtocol,
        securityService: SecurityServiceProtocol
    ) {
        self.favoriteRepository = favoriteRepository
        self.securityService = securityService
    }

    func canAddMoreFavorites() -> Bool {
        let currentCount = favoriteRepository.getFavorites().count
        return currentCount < 3 || securityService.isTokenValid()
    }

    func execute(catName: String, isLike: Bool,Image: String) -> Bool {
        guard canAddMoreFavorites() else { return false }
        let favorite = Favorite(name: catName, isLike: isLike, date: Date(), imageURL: Image)
        return favoriteRepository.saveFavorite(favorite)
    }

    func removeFavorite(catName: String) -> Bool {
        return favoriteRepository.deleteFavorite(name: catName)
    }
}
