//
//  GetProductsUseCase.swift
//  FirstTask
//
//  Created by Fatma on 23/12/2026.
//

struct GetProductsUseCase {
    let repository: ProductRepository
    func execute(limit: Int, skip: Int) async throws -> [Product] {
        try await repository.getProducts(limit: limit, skip: skip)
    }
}
