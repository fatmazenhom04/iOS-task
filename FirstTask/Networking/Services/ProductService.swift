//
//  ProductService.swift
//  FirstTask
//
//  Created by Fatma on 12/11/2026.
//

import Foundation
import Moya
internal import Alamofire

final class ProductService: ProductServiceProtocol {

    private let provider: MoyaProvider<ProductAPI>
    private let decoder = JSONDecoder()

        
    init(provider: MoyaProvider<ProductAPI> = MoyaProvider<ProductAPI>()) {
        self.provider = provider
    }

    func fetchProducts(
        limit: Int,
        skip: Int
    ) async throws -> [Product] {
        
        try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<[Product], Error>) in
            request(.products(limit: limit, skip: skip), as: ProductsResponse.self) { result in
                switch result {
                case .success(let response):
                    if response.products.isEmpty {
                        continuation.resume(throwing: AppError.emptyResponse)
                    } else {
                        continuation.resume(returning: response.products)
                    }
                case .failure(let error):
                    continuation.resume(throwing: error)
                }
            }
        }
    }
    
    func fetchProduct(id: Int) async throws -> Product {
            
        try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<Product, Error>) in
            request(.productDetails(id: id), as: Product.self) { result in
                switch result {
                case .success(let response):
                    continuation.resume(returning: response)
                case .failure(let error):
                    continuation.resume(throwing: error)
                }
            }
        }
    }
    
    func searchProducts(query: String) async throws -> [Product] {
        try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<[Product], Error>) in
            request(.search(query: query), as: ProductsResponse.self) { result in
                switch result {
                case .success(let response):
                    if response.products.isEmpty {
                        continuation.resume(throwing: AppError.emptyResponse)
                    } else {
                        continuation.resume(returning: response.products)
                    }
                case .failure(let error):
                    continuation.resume(throwing: error)
                }
            }
        }

    }

    private func request<T: Decodable>(
        _ target: ProductAPI,
        as type: T.Type,
        completion: @escaping (Result<T, AppError>) -> Void
    ) {
        provider.request(target) { [decoder] result in
            switch result {
            case .success(let response):
                do {
                    let value = try decoder.decode(T.self, from: response.data)
                    completion(.success(value))
                } catch {
                    completion(.failure(.decoding))
                }
            case .failure(let moyaError):
                completion(.failure(Self.map(moyaError)))
            }
        }
    }

    private static func map(_ error: MoyaError) -> AppError {
        if let statusCode = error.response?.statusCode {
            return .server(statusCode: statusCode)
        }

        if case .underlying(let underlying, _) = error {
            let urlError = (underlying.asAFError?.underlyingError as? URLError)
                ?? (underlying as? URLError)

            if let code = urlError?.code {
                if code == .notConnectedToInternet || code == .networkConnectionLost
                {
                    return .noConnection
                }
            }
        }

        return .unknown
    }
}
