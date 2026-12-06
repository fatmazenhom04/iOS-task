//
//  ProductView.swift
//  FirstTask
//
//  Created by Fatma on 12/11/2026.
//

import SwiftUI

struct ProductDetails: View {

    @StateObject private var viewModel: ProductViewModel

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
                    ProductPage(product: product, quantity: $viewModel.quantity)
                                        
                } else {
                    ProgressView()
                }
            }
            .task {
                viewModel.fetchProductDetails()
            }
    }
}


//
//#Preview {
//    ProductDetails(
//        productID: 2,
//        productService: ProductService()
//    )}
