//
//  ProductView.swift
//  FirstTask
//
//  Created by Fatma on 12/11/2026.
//

import SwiftUI

struct ProductDetails: View {

    @StateObject private var viewModel: ProductViewModel

    @State private var quantity = 1

    init(
        productID: Int,
        productService: ProductServiceProtocol
    ) {
        _viewModel = StateObject(
            wrappedValue: ProductViewModel(
                productID: productID,
                productService: productService
            )
        )
    }

    var body: some View {
            ZStack {
                if viewModel.isLoading && viewModel.product == nil {
                    
                    ProgressView("Loading product...")
                    
                } else if let error = viewModel.errorMessage {
                    
                    VStack(spacing: 12) {
                        Text(error)
                        
                        Button("Try Again") {
                            viewModel.fetchProductDetails()
                        }
                    }
                    
                } else if let product = viewModel.product {
                    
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
                            
                            VStack {
                                
                                HStack {
                                    Text(product.category.uppercased())
                                        .foregroundStyle(.secondary)
                                        .fontWeight(.bold)

                                    
                                    Spacer()
                                    
                                    HStack(spacing: 4) {
                                        Image(systemName: "star.fill")
                                            .foregroundStyle(.yellow)

                                        Text("\(product.rating, specifier: "%.1f")")
                                            .foregroundStyle(.black)
                                            .fontWeight(.bold)
                                    }
                                    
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
                                    Text("Description".uppercased())
                                        .font(.headline)
                                    
                                    Text(product.productDescription)
                                        .foregroundStyle(.secondary)
                                } .padding(.vertical)
                                

                                    Text("Quantity".uppercased())
                                    .font(.headline).frame(maxWidth: .infinity, alignment: .leading)
                                    
                                    Spacer()
                                HStack {
                                    HStack{
                                        Button {
                                            if quantity > 1 {
                                                quantity -= 1
                                            }
                                        } label: {
                                            Image(systemName: "minus")
                                        }
                                        .disabled(quantity <= 1)
                                        .foregroundStyle(quantity <= 1 ? .gray : .black)
                                        .padding(8)

                                        
                                        Text("\(quantity)")
                                            .frame(minWidth: 20)
                                            .padding(8)
                                        
                                        Button {
                                            quantity += 1
                                        } label: {
                                            Image(systemName: "plus")
                                        }
                                        .foregroundStyle(.black)
                                        .padding(8)

                                    }
                                    .background(Color(.systemGray5))
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                            }.padding()
                        }
                    }
                    .scrollIndicators(.hidden)
                    .ignoresSafeArea(edges: .top)
                    .toolbarBackground(.hidden, for: .navigationBar)
                    .safeAreaInset(edge: .bottom) {
                        HStack{
                            
                            
                            Button("Add to Cart") {
                                // Add to cart
                            }
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .foregroundStyle(.white)
                            .background(.black)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
//                            .padding()
                            .background(.background)
                            .frame(height: 50)
                            
                            Button {
                                    // Share product
                                } label: {
                                    Image(systemName: "point.3.filled.connected.trianglepath.dotted")
                                        .font(.system(size: 18, weight: .semibold))
                                        .frame(width: 50, height: 50)
                                        .background(Color(.systemGray5))
                                        .foregroundStyle(Color(.black))
                                        .clipShape(RoundedRectangle(cornerRadius: 12))
                                }
                        }.background(.white).padding(.horizontal)
                    }
                    
                } else {
                    ProgressView()
                }
            }
            .task {
                viewModel.fetchProductDetails()
            }
    }
}



#Preview {
    ProductDetails(
        productID: 2,
        productService: ProductService()
    )}
