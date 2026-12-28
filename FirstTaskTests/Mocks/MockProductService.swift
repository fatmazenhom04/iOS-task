//
//  MockProductService.swift
//  FirstTask
//
//  Created by Fatma on 06/12/2026.
//

// MockProductService.swift
import Foundation
@testable import FirstTask

final class MockProductService: ProductServiceProtocol {
    var fetchProductsHandler: (Int, Int) async throws -> [Product] = { _, _ in [] }
    var searchHandler: (String) async throws -> [Product] = { _ in [] }
    var fetchProductHandler: (Int) async throws -> Product = { _ in throw AppError.unknown }

    private(set) var fetchProductsCalls: [(limit: Int, skip: Int)] = []
    private(set) var searchCalls: [String] = []
    private(set) var fetchProductCalls: [Int] = []

    func fetchProducts(limit: Int, skip: Int) async throws -> [Product] {
        fetchProductsCalls.append((limit, skip))
        return try await fetchProductsHandler(limit, skip)
    }

    func searchProducts(query: String) async throws -> [Product] {
        searchCalls.append(query)
        return try await searchHandler(query)
    }

    func fetchProduct(id: Int) async throws -> Product {
        fetchProductCalls.append(id)
        return try await fetchProductHandler(id)
    }
}
