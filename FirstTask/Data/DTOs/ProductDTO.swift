//
//  ProductDTO.swift
//  FirstTask
//
//  Created by Fatma on 23/12/2026.
//

struct ProductDTO: Decodable {
    let id: Int
    let title: String
    let price: Double
    let productDescription: String
    let category: String
    let image: String
    let rating: Double
    let reviews: [ReviewDTO]?

    enum CodingKeys: String, CodingKey {
        case id, title, price, category, rating, reviews
        case productDescription = "description"
        case image = "thumbnail"
    }
}
