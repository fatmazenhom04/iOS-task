//
//  Product.swift
//  FirstTask
//
//  Created by Fatma on 09/11/2026.
//

import Foundation

struct ProductPresentable: Identifiable, Hashable {
    let id: Int
    let title: String
    let priceText: String
    let ratingText: String
    let category: String
    let reviewsCount: Int
    let imageURL: URL?
}
