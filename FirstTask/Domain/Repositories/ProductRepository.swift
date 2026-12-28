//
//  ProductRepository.swift
//  FirstTask
//
//  Created by Fatma on 23/12/2026.
//

protocol ProductRepository {
    func getProducts(limit: Int, skip: Int) async throws -> [Product]
    func getProduct(id: Int) async throws -> Product
    func searchProducts(query: String) async throws -> [Product]
}
