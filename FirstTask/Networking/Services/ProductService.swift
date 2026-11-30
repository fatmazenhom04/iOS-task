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
        skip: Int,
        completion: @escaping (Result<[Product], AppError>) -> Void
    ) {
        request(.products(limit: limit, skip: skip), as: ProductsResponse.self) { result in
            switch result {
            case .success(let response):
                if response.products.isEmpty {
                    completion(.failure(.emptyResponse))
                } else {
                    completion(.success(response.products))
                }
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    func fetchProduct(id: Int, completion: @escaping (Result<Product, AppError>) -> Void) {
        request(.productDetails(id: id), as: Product.self, completion: completion)
    }
    
    func searchProducts(query: String, completion: @escaping (Result<[Product], AppError>) -> Void) {
        request(.search(query: query), as: ProductsResponse.self) { result in
            switch result {
            case .success(let response):
                if response.products.isEmpty {
                    completion(.failure(.emptyResponse))
                } else {
                    completion(.success(response.products))
                }
            case .failure(let error):
                completion(.failure(error))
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
