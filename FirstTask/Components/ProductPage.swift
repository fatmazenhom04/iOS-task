//
//  ProductPage.swift
//  FirstTask
//
//  Created by Fatma on 25/11/2026.
//

import SwiftUI

struct ProductPage: View {
    let product: Product
    @Binding var quantity: Int

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                AsyncImage(url: URL(string: product.image)) { image in
                    image
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                } placeholder: {
                    ProgressView()
                }
                .frame(maxWidth: .infinity)
                .background(Color(.systemGray5))
                .ignoresSafeArea(edges: .top)
                
                ProductInfo(product: product)
                    
                QuantityModifier(quantity: $quantity)
                
            }.padding()
        }
        .scrollIndicators(.hidden)
        .ignoresSafeArea(edges: .top)
        .toolbarBackground(.hidden, for: .navigationBar)
        .safeAreaInset(edge: .bottom) {
            Bottom()
        }

    }
}
