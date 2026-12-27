////
////  ProductsContent.swift
////  FirstTask
////
////  Created by Fatma on 16/11/2026.
////
//import SwiftUI
//
//@available(iOS 17.0, *)
//struct ProductsContent: View {
//
//    @ObservedObject var viewModel: ProductListViewModel
//
//    var body: some View {
//        if viewModel.isLoading && viewModel.displayedProducts.isEmpty {
//
//            ProgressView("Loading products...")
//
//        } else if let error = viewModel.error {
//            
//            if error == .emptyResponse {
//                    if viewModel.activeQuery.isEmpty {
//                        ContentUnavailableView(
//                            "No Products",
//                            systemImage: "shippingbox",
//                            description: Text("No products are available right now.")
//                        )
//                    } else {
//                        ContentUnavailableView.search(text: viewModel.activeQuery)
//                    }
//                } else {
//                    ContentUnavailableView {
//                        Label("Something went wrong", systemImage: "exclamationmark.circle")
//                    } description: {
//                        Text(error.message)
//                    } actions: {
//                        Button("Try Again") { viewModel.fetchProducts() }
//                    }
//                }
//
//        }
//        else {
//
//            ScrollView {
//                LazyVStack(spacing: 16) {
//                    ForEach(viewModel.displayedProducts) { product in
//                        NavigationLink {
//                            ProductDetails(
//                                productID: product.id,
//                                productService: productService
//                            )
//                        } label: {
//                            ProductCard(
//                                product: product,
//                                isFavorite: viewModel.favoriteProductIDs.contains(product.id),
//                                onFavoriteTap: {
//                                    viewModel.toggleFavorite(product: product)
//                                }
//                            )
//                            .onAppear {
//                                if product.id == viewModel.displayedProducts.last?.id {
//                                    viewModel.fetchProducts()
//                                }
//                            }
//                        }
//                        .buttonStyle(.plain)
//                    }
//
//                    if viewModel.isLoading {
//                        ProgressView()
//                            .padding()
//                    }
//                }
//            }
//            .scrollIndicators(.hidden)
//        }
//    }
//}
