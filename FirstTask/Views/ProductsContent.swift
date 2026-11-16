//
//  ProductsContent.swift
//  FirstTask
//
//  Created by Fatma on 16/11/2026.
//
import SwiftUI

@available(iOS 17.0, *)
struct ProductsContent: View {

    @ObservedObject var viewModel: ProductListViewModel

    var body: some View {
        if viewModel.isLoading && viewModel.products.isEmpty {

            ProgressView("Loading products...")

        } else if let error = viewModel.errorMessage {

            VStack(spacing: 12) {
                Image(systemName: "exclamationmark.circle")
                    .font(.largeTitle)

                Text(error)
                    .foregroundStyle(.secondary)

                Button("Try Again") {
                    viewModel.fetchProducts()
                }
            }

        } else if viewModel.products.isEmpty {

            ContentUnavailableView(
                "No Products",
                systemImage: "shippingbox",
                description: Text("No products are available right now.")
            )

        } else {

            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(viewModel.products) { product in
                        NavigationLink {
                            ProductDetails(
                                productID: product.id,
                                productService: ProductService()
                            )
                        } label: {
                            ProductCard(
                                product: product,
                                isFavorite: viewModel.favoriteProductIDs.contains(product.id),
                                onFavoriteTap: {
                                    viewModel.toggleFavorite(product: product)
                                }
                            )
                            .onAppear {
                                if product.id == viewModel.products.last?.id {
                                    viewModel.fetchProducts()
                                }
                            }
                        }
                        .buttonStyle(.plain)
                    }

                    if viewModel.isLoading {
                        ProgressView()
                            .padding()
                    }
                }
            }
            .scrollIndicators(.hidden)
        }
    }
}
