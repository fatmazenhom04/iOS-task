//
//  ProductInfo.swift
//  FirstTask
//
//  Created by Fatma on 25/11/2026.
//

import SwiftUI

struct ProductInfo: View {
    let product: ProductDetailPresentable
    
    var body: some View {
        HStack {
            Text(product.category.uppercased())
                .foregroundStyle(.secondary)
                .fontWeight(.bold)

            
            Spacer()
            
            Image(systemName: "star.fill")
                .foregroundStyle(.yellow)

            Text(product.ratingText)
                .foregroundStyle(.black)
                .fontWeight(.bold)
            
            Text("(\(product.reviewsCount) reviews)")
                .foregroundStyle(.secondary)
        }
        
        Text(product.title)
            .font(.title2)
            .fontWeight(.bold)
            .frame(maxWidth: .infinity, alignment: .leading)
            
        
        Text(product.priceText)
            .font(.title2)
            .fontWeight(.semibold)
            .frame(maxWidth: .infinity, alignment: .leading)
        
        VStack(alignment: .leading, spacing: 8) {
            Text("Description").textCase(.uppercase)
                .font(.headline)
            
            Text(product.description)
                .foregroundStyle(.secondary)
        } .padding(.vertical)
    }
}
