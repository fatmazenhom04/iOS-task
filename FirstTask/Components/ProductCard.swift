//
//  ProductCard.swift
//  FirstTask
//
//  Created by Fatma on 15/11/2026.
//
import SwiftUI

struct ProductCard: View {
    let product: Product
    @State private var isFavorite = false
    
    var body: some View {
        VStack {
            ZStack(alignment: .topTrailing) {
                
                AsyncImage(url: URL(string: product.image)) { phase in
                    if let image = phase.image {
                        image
                            .resizable()
                            .scaledToFill()
                    } else {
                        Image("image")
                            .resizable()
                            .scaledToFill()
                    }
                }
                .frame(maxWidth: .infinity)
//                .frame(height: 200)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 12))
    
                Button {
                    isFavorite.toggle()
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
