//
//  SearchProductsUseCase.swift
//  FirstTask
//
//  Created by Fatma on 23/12/2026.
//

struct SearchProductsUseCase {
    let repository: ProductRepository
    func execute(query: String) async throws -> [Product] {
        try await repository.searchProducts(query: query)
    }
}
