//
//  ProductRemoteDataSource.swift
//  FirstTask
//
//  Created by Fatma on 23/12/2026.
//

// DataSources/ProductRemoteDataSource.swift
import Moya
import Foundation

protocol ProductRemoteDataSource {
    func fetchProducts(limit: Int, skip: Int) async throws -> ProductsResponseDTO
    func fetchProduct(id: Int) async throws -> ProductDTO
    func searchProducts(query: String) async throws -> ProductsResponseDTO
}

final class ProductRemoteDataSourceImpl: ProductRemoteDataSource {
    private let provider: MoyaProvider<ProductAPI>
    private let decoder = JSONDecoder()
    
    init(provider: MoyaProvider<ProductAPI> = MoyaProvider<ProductAPI>()) {
            self.provider = provider
        }

    func fetchProducts(limit: Int, skip: Int) async throws -> ProductsResponseDTO {
            try await request(.list(limit: limit, skip: skip))
        }
    
    func searchProducts(query: String) async throws -> ProductsResponseDTO {
        try await request(.search(query: query))
    }

    func fetchProduct(id: Int) async throws -> ProductDTO {
        try await request(.detail(id: id))
    }

    private func request<T: Decodable>(_ target: ProductAPI) async throws -> T {
        try await withCheckedThrowingContinuation { continuation in
            provider.request(target) { [decoder] result in
                switch result {
                case .success(let response):
                    do {
                        let ok = try response.filterSuccessfulStatusCodes()
                        continuation.resume(returning: try decoder.decode(T.self, from: ok.data))
                    } catch {
                        continuation.resume(throwing: error)
                    }
                case .failure(let error):
                    continuation.resume(throwing: error)
                }
            }
        }
    }
}
