//
//  Review.swift
//  FirstTask
//
//  Created by Fatma on 09/11/2026.
//

struct Review: Codable, Hashable {
    let rating: Int
    let comment: String
    let date: String
    let reviewerName: String
}
