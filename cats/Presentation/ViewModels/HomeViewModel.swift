//
//  HomeViewModel.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import Foundation

enum HomeViewState {
    case idle
    case loading
    case loaded([Cat])
    case error(String)
    case empty
}

class HomeViewModel {
    
    private let getCatListUseCase: GetCatListUseCaseProtocol
    private let toggleFavoriteUseCase: ToggleFavoriteUseCaseProtocol
    private let getFavoritesUseCase: GetFavoritesUseCaseProtocol
    private let securityService: SecurityServiceProtocol
    
    private(set) var state: HomeViewState = .idle {
        didSet {
            onStateChanged?(state)
        }
    }
    
    private(set) var cats: [Cat] = []
    private(set) var favorites: [Favorite] = []
    
    var onStateChanged: ((HomeViewState) -> Void)?
    
    init(getCatListUseCase: GetCatListUseCaseProtocol,
         toggleFavoriteUseCase: ToggleFavoriteUseCaseProtocol,
         getFavoritesUseCase: GetFavoritesUseCaseProtocol,
         securityService: SecurityServiceProtocol) {
        self.getCatListUseCase = getCatListUseCase
        self.toggleFavoriteUseCase = toggleFavoriteUseCase
        self.getFavoritesUseCase = getFavoritesUseCase
        self.securityService = securityService
    }
    
    func loadCats() {
        state = .loading
        
        getCatListUseCase.execute { [weak self] result in
            guard let self = self else { return }
            
            DispatchQueue.main.async {
                switch result {
                case .success(let cats):
                    self.cats = cats
                    if cats.isEmpty {
                        self.state = .empty
                    } else {
                        self.state = .loaded(cats)
                    }
                    
                case .failure(let error):
                    self.state = .error(error.localizedDescription)
                }
            }
        }
    }
    
    func linkCard(number: String, cvv: String, expiry: String) -> Bool {
        return securityService.linkTestCard(number: number, cvv: cvv, expiry: expiry) != nil
    }
    
    func loadFavorites() {
        favorites = getFavoritesUseCase.execute()
    }
    
    func toggleLike(for catName: String, currentStatus: Bool?,Image:String) -> Bool {
        if currentStatus == true {
            return toggleFavoriteUseCase.removeFavorite(catName: catName)
        }
        return toggleFavoriteUseCase.execute(catName: catName, isLike: true, Image: Image)
    }
    
    func toggleDislike(for catName: String, currentStatus: Bool?,Image:String) -> Bool {
        if currentStatus == false {
            return toggleFavoriteUseCase.removeFavorite(catName: catName)
        }
        return toggleFavoriteUseCase.execute(catName: catName, isLike: false, Image: Image)
    }
    
    func getCat(at index: Int) -> Cat? {
        guard index < cats.count else { return nil }
        return cats[index]
    }
    
    func updateCatLikeStatus(at index: Int, isLiked: Bool?) {
        guard index < cats.count else { return }
        cats[index].isLiked = isLiked
    }
    
    func canAddMoreFavorites() -> Bool {
        return toggleFavoriteUseCase.canAddMoreFavorites()
    }
    
    var numberOfCats: Int {
        return cats.count
    }
    
    var numberOfFavorites: Int {
        return favorites.count
    }
}
