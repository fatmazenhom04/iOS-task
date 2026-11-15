//
//  ProductList.swift
//  FirstTask
//
//  Created by Fatma on 12/11/2026.
//

import SwiftUI

struct ProductList: View {

    @StateObject private var viewModel: ProductListViewModel

    init(productService: ProductServiceProtocol) {
        _viewModel = StateObject(
            wrappedValue: ProductListViewModel(
                productService: productService
            )
        )
    }
    
    var body: some View {
        GeometryReader { geometry in

        VStack {
            Text("New Arrivals").font(.title).frame(maxWidth: .infinity, alignment: .leading).fontWeight(.bold)

            Text("Discover our latest collection").font(.system(size: 14)).foregroundStyle(.secondary).frame(maxWidth: .infinity, alignment: .leading)

            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)

                TextField("Search products...", text: .constant(""))
            }
            .padding(12)
            .background(Color(.systemGray6))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .padding(.vertical)
            
            ScrollView {
                                LazyVStack(spacing: 16) {
                                    ForEach(viewModel.products) { product in
                                        ProductCard(product: product)
                                            .onAppear {
                                                if product.id == viewModel.products.last?.id {
                                                    viewModel.fetchProducts()
                                                }
                                            }
                                    }

                                    if viewModel.isLoading {
                                        ProgressView()
                                    }
                                }
                            }
                            .scrollIndicators(.hidden)
            
        }
        .frame(width: geometry.size.width * 0.85)
        .frame(maxWidth: .infinity)
    }
        .task {
                    viewModel.fetchProducts()
                }
    }
}

#Preview {
    ProductList(productService: ProductService())
}
