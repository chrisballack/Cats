//
//  FavoriteLocalDataSource.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import Foundation
import SQLite3

protocol FavoriteLocalDataSourceProtocol {
    func saveFavorite(name: String, isLike: Bool, date: Date, imageURL: String?) -> Bool
    func deleteFavorite(name: String) -> Bool
    func getAllFavorites() -> [(Favorite)]
    func checkIfFavorite(name: String) -> Bool
}

class FavoriteLocalDataSource: FavoriteLocalDataSourceProtocol {
    
    private var database: OpaquePointer?
    
    init() {
        setupDatabase()
    }
    
    deinit {
        sqlite3_close(database)
    }
    
    private func setupDatabase() {
        let path = NSSearchPathForDirectoriesInDomains(
            .documentDirectory, .userDomainMask, true
        ).first!
        
        let databasePath = "\(path)/torrecats.sqlite3"
        
        if sqlite3_open(databasePath, &database) == SQLITE_OK {
            createTable()
        } else {
            print("Error opening database")
        }
    }
    
    private func createTable() {
        let createTableQuery = """
        CREATE TABLE IF NOT EXISTS favorites (
            name TEXT PRIMARY KEY,
            isLike INTEGER NOT NULL,
            date REAL NOT NULL,
            imageURL TEXT
        );
        """
        
        if sqlite3_exec(database, createTableQuery, nil, nil, nil) != SQLITE_OK {
            let errorMessage = String(cString: sqlite3_errmsg(database))
            print("Error creating table: \(errorMessage)")
        }
    }
    
    func saveFavorite(name: String, isLike: Bool, date: Date, imageURL: String?) -> Bool {
        let insertQuery = """
        INSERT OR REPLACE INTO favorites (name, isLike, date, imageURL)
        VALUES (?, ?, ?, ?);
        """
        
        var statement: OpaquePointer?
        
        guard sqlite3_prepare_v2(database, insertQuery, -1, &statement, nil) == SQLITE_OK else {
            let errorMessage = String(cString: sqlite3_errmsg(database))
            print("Error preparing insert: \(errorMessage)")
            return false
        }
        
        sqlite3_bind_text(statement, 1, (name as NSString).utf8String, -1, nil)
        sqlite3_bind_int(statement, 2, isLike ? 1 : 0)
        sqlite3_bind_double(statement, 3, date.timeIntervalSince1970)
        
        if let imageURL = imageURL {
            sqlite3_bind_text(statement, 4, (imageURL as NSString).utf8String, -1, nil)
        } else {
            sqlite3_bind_null(statement, 4)
        }
        
        let result = sqlite3_step(statement) == SQLITE_DONE
        sqlite3_finalize(statement)
        
        if !result {
            let errorMessage = String(cString: sqlite3_errmsg(database))
            print("Error saving favorite: \(errorMessage)")
        }
        
        return result
    }
    
    func deleteFavorite(name: String) -> Bool {
        let deleteQuery = "DELETE FROM favorites WHERE name = ?;"
        
        var statement: OpaquePointer?
        
        guard sqlite3_prepare_v2(database, deleteQuery, -1, &statement, nil) == SQLITE_OK else {
            let errorMessage = String(cString: sqlite3_errmsg(database))
            print("Error preparing delete: \(errorMessage)")
            return false
        }
        
        sqlite3_bind_text(statement, 1, (name as NSString).utf8String, -1, nil)
        
        let result = sqlite3_step(statement) == SQLITE_DONE
        sqlite3_finalize(statement)
        
        if !result {
            let errorMessage = String(cString: sqlite3_errmsg(database))
            print("Error deleting favorite: \(errorMessage)")
        }
        
        return result
    }
    
    func getAllFavorites() -> [(Favorite)] {
        var favorites: [(Favorite)] = []
        
        let selectQuery = "SELECT name, isLike, date, imageURL FROM favorites;"
        
        var statement: OpaquePointer?
        
        guard sqlite3_prepare_v2(database, selectQuery, -1, &statement, nil) == SQLITE_OK else {
            let errorMessage = String(cString: sqlite3_errmsg(database))
            print("Error preparing select: \(errorMessage)")
            return []
        }
        
        while sqlite3_step(statement) == SQLITE_ROW {
            let name = String(cString: sqlite3_column_text(statement, 0))
            let isLike = sqlite3_column_int(statement, 1) == 1
            let dateTimestamp = sqlite3_column_double(statement, 2)
            let date = Date(timeIntervalSince1970: dateTimestamp)
            var imageURL = String(cString: sqlite3_column_text(statement, 3))
            
            favorites.append(Favorite(name: name, isLike:isLike, date: date, imageURL: imageURL))
        }
        
        sqlite3_finalize(statement)
        
        return favorites
    }
    
    func checkIfFavorite(name: String) -> Bool {
        let checkQuery = "SELECT COUNT(*) FROM favorites WHERE name = ?;"
        
        var statement: OpaquePointer?
        
        guard sqlite3_prepare_v2(database, checkQuery, -1, &statement, nil) == SQLITE_OK else {
            let errorMessage = String(cString: sqlite3_errmsg(database))
            print("Error preparing check: \(errorMessage)")
            return false
        }
        
        sqlite3_bind_text(statement, 1, (name as NSString).utf8String, -1, nil)
        
        var result = false
        
        if sqlite3_step(statement) == SQLITE_ROW {
            let count = sqlite3_column_int(statement, 0)
            result = count > 0
        }
        
        sqlite3_finalize(statement)
        
        return result
    }
}
