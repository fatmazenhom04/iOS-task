//
//  ProductDTOMapper.swift
//  FirstTask
//
//  Created by Fatma on 23/12/2026.
//

import Foundation

extension ProductDTO {
    func toEntity() -> Product {
        Product(id: id,
                title: title,
                price: price,
                description: productDescription,
                category: category,
                imageURL: URL(string: image),
                rating: rating,
                reviews: (reviews ?? []).map { $0.toEntity() })   // your old default
    }
}

extension ReviewDTO {
    func toEntity() -> Review {
        Review(rating: rating, comment: comment, date: date, reviewerName: reviewerName)
    }
}
