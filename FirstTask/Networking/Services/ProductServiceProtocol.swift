//
//  ProductServiceProtocol.swift
//  FirstTask
//
//  Created by Fatma on 12/11/2026.
//

import Foundation

protocol ProductServiceProtocol {
    func fetchProducts(
        limit: Int,
        skip: Int,
        completion: @escaping (Result<[Product], AppError>) -> Void
    )

    func fetchProduct(
        id: Int,
        completion: @escaping (Result<Product, AppError>) -> Void
    )
    
    func searchProducts(
        query: String,
        completion: @escaping (Result<[Product], AppError>) -> Void
    )
}
