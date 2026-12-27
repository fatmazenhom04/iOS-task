//
//  PresentableMapper.swift
//  FirstTask
//
//  Created by Fatma on 23/12/2026.
//

// Mappers/Presentable+Mapper.swift
import Foundation
extension ProductPresentable {
    init(_ p: Product) {
        self.init(id: p.id,
                  title: p.title,
                  priceText: p.price.formatted(.currency(code: "USD")),
                  ratingText: String(format: "%.1f", p.rating),
                  category: p.category.uppercased(),
                  reviewsCount: p.reviews.count,
                  imageURL: p.imageURL)
    }
}

extension ProductDetailPresentable {
    init(_ p: Product) {
        self.init(title: p.title,
                  priceText: p.price.formatted(.currency(code: "USD")),
                  ratingText: String(format: "%.1f", p.rating),
                  category: p.category.capitalized,
                  description: p.description,
                  imageURL: p.imageURL,
                  reviews: p.reviews.enumerated().map { index, r in
                      ReviewPresentable(id: index,
                                        reviewerName: r.reviewerName,
                                        rating: r.rating,
                                        comment: r.comment,
                                        dateText: String(r.date.prefix(10)))
                  },
                  reviewsCount: p.reviews.count
        )
        
        
    }
}
