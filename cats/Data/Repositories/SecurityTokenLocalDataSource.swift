//
//  SecurityTokenLocalDataSource.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

protocol SecurityTokenLocalDataSourceProtocol {
    func saveToken(_ token: String) -> Bool
    func getToken() -> String?
    func deleteToken() -> Bool
}

class SecurityTokenLocalDataSource: SecurityTokenLocalDataSourceProtocol {
    private let key = "com.torrecats.security.token"
    
    func saveToken(_ token: String) -> Bool {
        return KeychainService.save(token, forKey: key)
    }
    
    func getToken() -> String? {
        return KeychainService.load(forKey: key)
    }
    
    func deleteToken() -> Bool {
        return KeychainService.delete(forKey: key)
    }
}
