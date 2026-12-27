//
//  GetProductDetailUseCase.swift
//  FirstTask
//
//  Created by Fatma on 23/12/2026.
//

struct GetProductDetailUseCase {
    let repository: ProductRepository
    func execute(id: Int) async throws -> Product {
        try await repository.getProduct(id: id)
    }
}
