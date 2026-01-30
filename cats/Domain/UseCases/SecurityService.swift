//
//  SecurityService.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import Foundation

protocol SecurityServiceProtocol {
    func isTokenValid() -> Bool
    func linkTestCard(number: String, cvv: String, expiry: String) -> String?
    func unlinkCard() -> Bool
}

class SecurityService: SecurityServiceProtocol {
    private let repository: SecurityRepositoryProtocol

    init(repository: SecurityRepositoryProtocol) {
        self.repository = repository
    }

    func isTokenValid() -> Bool {
        return repository.getToken() != nil
    }

    func linkTestCard(number: String, cvv: String, expiry: String) -> String? {
        guard number.count >= 12, cvv.count >= 3, !expiry.isEmpty else {
            return nil
        }

        let token = "tkn_\(UUID().uuidString)"
        let saved = repository.saveToken(token)
        return saved ? token : nil
    }

    func unlinkCard() -> Bool {
        return repository.deleteToken()
    }
}
