//
//  ProductList.swift
//  FirstTask
//
//  Created by Fatma on 12/11/2026.
//

import SwiftUI

struct ProductList: View {
    
    @StateObject private var viewModel: ProductListViewModel
    @EnvironmentObject var lang: LanguageManager
    private let productService: ProductServiceProtocol
    
    init(productService: ProductServiceProtocol) {
        self.productService = productService
        _viewModel = StateObject(
            wrappedValue: ProductListViewModel(productService: productService)
        )
    }
    
    var body: some View {
        GeometryReader { geometry in
            NavigationStack {
                VStack {
                    HStack{
                        Text("new_arrivals").font(.title).frame(maxWidth: .infinity, alignment: .leading).fontWeight(.bold)
                        
                        
                        Button { lang.toggle() } label: {
                            Image(systemName: "globe").foregroundStyle(Color(.gray))
                        }
                    }
                    
                    Text("Discover our latest collection").font(.system(size: 14)).foregroundStyle(.secondary).frame(maxWidth: .infinity, alignment: .leading)
                    
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundStyle(.secondary)
                        

                        TextField("Search products...", text: $viewModel.query, axis: .vertical)
                            .lineLimit(1)
                            .multilineTextAlignment(.leading)
                            .id(lang.code)
                    }
                    .padding(12)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .padding(.vertical)
                    
                    if #available(iOS 17.0, *) {
                        ProductsContent(viewModel: viewModel, productService: productService)
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                
                                ForEach(viewModel.displayedProducts) { product in
                                    
                                    NavigationLink {
                                        ProductDetails(
                                            productID: product.id,
                                            productService: productService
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
                                }
                            }
                        }
                        .scrollIndicators(.hidden)
                    }
                    
                }
                .frame(width: geometry.size.width * 0.85)
                .frame(maxWidth: .infinity)
            }}
        .task {
            viewModel.fetchProducts()
        }
    }
}

//#Preview {
//    ProductList(productService: ProductService())
//}
