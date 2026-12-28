//
//  APIConstants.swift
//  FirstTask
//
//  Created by Fatma on 09/11/2026.
//
import Foundation

enum APIConstants {
    static let baseURL = URL(string: "https://dummyjson.com")!
    
    enum Endpoints {
        static let products = "/products"
        
        static func product(id: Int) -> String {
                    "\(products)/\(id)"
                }
        
        static let search = "/products/search"
    }
}
