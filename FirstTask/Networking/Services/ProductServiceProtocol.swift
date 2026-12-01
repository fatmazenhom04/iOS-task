//
//  ProductServiceProtocol.swift
//  FirstTask
//
//  Created by Fatma on 12/11/2026.
//

import Foundation

protocol ProductServiceProtocol {
    func  fetchProducts(
        limit: Int,
        skip: Int
    ) async throws -> [Product]

    func fetchProduct(
        id: Int
    ) async throws -> Product
    
    func searchProducts(
        query: String
    ) async throws -> [Product]
}
