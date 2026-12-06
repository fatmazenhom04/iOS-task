//
//  ProductCard.swift
//  FirstTask
//
//  Created by Fatma on 15/11/2026.
//
import SwiftUI
import Kingfisher

struct ProductCard: View {
    let product: Product
    let isFavorite: Bool
    let onFavoriteTap: () -> Void
    
    var body: some View {
        VStack {
            ZStack(alignment: .topTrailing) {
                
                KFImage(URL(string: product.image))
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
                    .clipped()
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                
                Button {
                    onFavoriteTap()
                } label: {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .foregroundStyle(.black)
                        .padding(8)
                        .background(.white, in: Circle())
                }
                .padding(8)
            }
            Text(product.category).font(.caption).foregroundStyle(.secondary).frame(maxWidth: .infinity, alignment: .leading).textCase(.uppercase)
            Text(product.title).font(.headline).frame(maxWidth: .infinity, alignment: .leading)
            Text("$\(product.price, specifier: "%.2f")").font(.subheadline).frame(maxWidth: .infinity, alignment: .leading)

        }
    }
}
