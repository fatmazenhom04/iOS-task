//
//  ProductsResponse.swift
//  FirstTask
//
//  Created by Fatma on 09/11/2026.
//

import Foundation

struct ReviewPresentable: Identifiable {
    let id: Int
    let reviewerName: String
    let rating: Int
    let comment: String
    let dateText: String
}

struct ProductDetailPresentable {
    let title: String
    let priceText: String
    let ratingText: String
    let category: String
    let description: String
    let imageURL: URL?
    let reviews: [ReviewPresentable]
    let reviewsCount: Int
}
