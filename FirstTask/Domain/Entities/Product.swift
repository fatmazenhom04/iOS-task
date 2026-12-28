//
//  Product.swift
//  FirstTask
//
//  Created by Fatma on 23/12/2026.
//

import Foundation

struct Product {
    let id: Int
    let title: String
    let price: Double
    let description: String
    let category: String
    let imageURL: URL?
    let rating: Double
    let reviews: [Review]
}
