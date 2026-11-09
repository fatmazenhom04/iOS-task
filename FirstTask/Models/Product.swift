//
//  Product.swift
//  FirstTask
//
//  Created by Fatma on 09/11/2026.
//

struct Product: Codable, Identifiable, Hashable {
    let id : Int
    let title : String
    let price: Double
    let productDescription : String
    let category : String
    let image: String
    let rating : Double
    let reviews : [Review]
    
    var reviewsCount: Int {reviews.count}
    
    enum CodingKeys : String, CodingKey {
        case id
        case title
        case price
        case productDescription = "description"
        case category
        case reviews
        case rating
        case image = "thumbnail"
    }
    
    init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            id = try container.decode(Int.self, forKey: .id)
            title = try container.decode(String.self, forKey: .title)
            price = try container.decode(Double.self, forKey: .price)
            productDescription = try container.decode(String.self, forKey: .productDescription)
            category = try container.decode(String.self, forKey: .category)
            image = try container.decode(String.self, forKey: .image)
            rating = try container.decode(Double.self, forKey: .rating)
            reviews = try container.decodeIfPresent([Review].self, forKey: .reviews) ?? []
        }
}
