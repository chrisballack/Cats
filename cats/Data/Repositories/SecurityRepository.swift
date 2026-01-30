//
//  SecurityRepository.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import Foundation

protocol SecurityRepositoryProtocol {
    func saveToken(_ token: String) -> Bool
    func getToken() -> String?
    func deleteToken() -> Bool
}

class SecurityRepository: SecurityRepositoryProtocol {
    private let localDataSource: SecurityTokenLocalDataSourceProtocol

    init(localDataSource: SecurityTokenLocalDataSourceProtocol) {
        self.localDataSource = localDataSource
    }

    func saveToken(_ token: String) -> Bool {
        return localDataSource.saveToken(token)
    }

    func getToken() -> String? {
        return localDataSource.getToken()
    }

    func deleteToken() -> Bool {
        return localDataSource.deleteToken()
    }
}
