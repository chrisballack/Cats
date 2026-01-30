//
//  DependencyContainer.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import Foundation

class DependencyContainer {
    
    static let shared = DependencyContainer()
    
    private init() {}
    
    private let apiBaseURL = "https://api.thecatapi.com"
    private let catsEndpoint = "/v1/breeds"
    
    private lazy var catRemoteDataSource: CatRemoteDataSourceProtocol = {
        return CatRemoteDataSource(baseURL: apiBaseURL, endpoint: catsEndpoint)
    }()
    
    private lazy var favoriteLocalDataSource: FavoriteLocalDataSourceProtocol = {
        return FavoriteLocalDataSource()
    }()
    
    private lazy var catRepository: CatRepositoryProtocol = {
        return CatRepository(remoteDataSource: catRemoteDataSource)
    }()
    
    private lazy var favoriteRepository: FavoriteRepositoryProtocol = {
        return FavoriteRepository(localDataSource: favoriteLocalDataSource)
    }()
    
    func makeGetCatListUseCase() -> GetCatListUseCaseProtocol {
        return GetCatListUseCase(
            catRepository: catRepository,
            favoriteRepository: favoriteRepository
        )
    }
    
    private lazy var securityTokenLocalDataSource: SecurityTokenLocalDataSourceProtocol = {
        return SecurityTokenLocalDataSource()
    }()
    
    private lazy var securityRepository: SecurityRepositoryProtocol = {
        return SecurityRepository(localDataSource: securityTokenLocalDataSource)
    }()
    
    private lazy var securityService: SecurityServiceProtocol = {
        return SecurityService(repository: securityRepository)
    }()
    
    func makeToggleFavoriteUseCase() -> ToggleFavoriteUseCaseProtocol {
        return ToggleFavoriteUseCase(
            favoriteRepository: favoriteRepository,
            securityService: securityService
        )
    }
    
    func makeGetFavoritesUseCase() -> GetFavoritesUseCaseProtocol {
        return GetFavoritesUseCase(favoriteRepository: favoriteRepository)
    }
    
    func makeHomeViewModel() -> HomeViewModel {
        return HomeViewModel(
            getCatListUseCase: makeGetCatListUseCase(),
            toggleFavoriteUseCase: makeToggleFavoriteUseCase(),
            getFavoritesUseCase: makeGetFavoritesUseCase(),
            securityService: securityService
        )
    }
}
