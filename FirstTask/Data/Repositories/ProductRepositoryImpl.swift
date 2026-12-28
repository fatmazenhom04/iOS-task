//
//  ProductRepositoryImpl.swift
//  FirstTask
//
//  Created by Fatma on 23/12/2026.
//

final class ProductRepositoryImpl: ProductRepository {
    private let remote: ProductRemoteDataSource
    init(remote: ProductRemoteDataSource) { self.remote = remote }

    func getProducts(limit: Int, skip: Int) async throws -> [Product] {
        let response = try await remote.fetchProducts(limit: limit, skip: skip)
        guard !response.products.isEmpty else { throw AppError.emptyResponse }
        return response.products.map { $0.toEntity() }
    }

    func getProduct(id: Int) async throws -> Product {
        try await remote.fetchProduct(id: id).toEntity()
    }

    func searchProducts(query: String) async throws -> [Product] {
        let response = try await remote.searchProducts(query: query)
        guard !response.products.isEmpty else { throw AppError.emptyResponse }
        return response.products.map { $0.toEntity() }
    }
}
