//
//  ProductPage.swift
//  FirstTask
//
//  Created by Fatma on 25/11/2026.
//

import SwiftUI
import Kingfisher

struct ProductPage: View {
    let product: ProductDetailPresentable
    @Binding var quantity: Int
    let onIncrement: () -> Void
    let onDecrement: () -> Void
    

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                KFImage(product.imageURL)
                    .placeholder {
                        Image("image")
                            .resizable()
                            .scaledToFill()
                    }
                    .fade(duration: 0.25)
                    .cancelOnDisappear(true)
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .background(Color(.systemGray5))
                    .ignoresSafeArea(edges: .top)
                
                ProductInfo(product: product)
                    
                QuantityModifier(quantity: $quantity, onIncrement: onIncrement, onDecrement: onDecrement)
                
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
