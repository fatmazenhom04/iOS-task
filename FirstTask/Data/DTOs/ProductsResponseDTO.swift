//
//  ProductsResponseDTO.swift
//  FirstTask
//
//  Created by Fatma on 23/12/2026.
//

struct ProductsResponseDTO: Decodable {
    let products: [ProductDTO]
    let total: Int
    let skip: Int
    let limit: Int
}
