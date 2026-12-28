//
//  ReviewDTO.swift
//  FirstTask
//
//  Created by Fatma on 23/12/2026.
//

struct ReviewDTO: Decodable {
    let rating: Int
    let comment: String
    let date: String
    let reviewerName: String
}
