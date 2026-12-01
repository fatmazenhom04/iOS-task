//
//  ProductInfo.swift
//  FirstTask
//
//  Created by Fatma on 25/11/2026.
//

import SwiftUI

struct ProductInfo: View {
    let product: Product
    
    var body: some View {
        HStack {
            Text(product.category.uppercased())
                .foregroundStyle(.secondary)
                .fontWeight(.bold)

            
            Spacer()
            
            Image(systemName: "star.fill")
                .foregroundStyle(.yellow)

            Text("\(product.rating, specifier: "%.1f")")
                .foregroundStyle(.black)
                .fontWeight(.bold)
            
            Text("(\(product.reviewsCount) reviews)")
                .foregroundStyle(.secondary)
        }
        
        Text(product.title)
            .font(.title2)
            .fontWeight(.bold)
            .frame(maxWidth: .infinity, alignment: .leading)
            
        
        Text("$\(product.price, specifier: "%.2f")")
            .font(.title2)
            .fontWeight(.semibold)
            .frame(maxWidth: .infinity, alignment: .leading)
        
        VStack(alignment: .leading, spacing: 8) {
            Text("Description").textCase(.uppercase)
                .font(.headline)
            
            Text(product.productDescription)
                .foregroundStyle(.secondary)
        } .padding(.vertical)
    }
}
