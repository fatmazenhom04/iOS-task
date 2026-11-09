//
//  ProductsResponse.swift
//  FirstTask
//
//  Created by Fatma on 09/11/2026.
//

struct ProductsResponse: Codable {
    let products: [Product]
    let total: Int
    let skip: Int
    let limit: Int
}
