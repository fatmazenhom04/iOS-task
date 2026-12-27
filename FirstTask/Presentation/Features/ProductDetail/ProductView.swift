//
//  ProductView.swift
//  FirstTask
//
//  Created by Fatma on 12/11/2026.
//

import SwiftUI

struct ProductDetails: View {

    @StateObject var viewModel: ProductViewModel

    var body: some View {
        
        Group {
            switch viewModel.state {
            case .loading: ProgressView("Loading product...")
            case .failed(let message):
                VStack {
                    Text(message)
                    Button("Retry") { Task { await viewModel.load() } }
                }
            case .loaded(let p):
                ProductPage(product: p, quantity: $viewModel.quantity, onIncrement: viewModel.increment, onDecrement: viewModel.decrement)
            }
        }
        .task { await viewModel.load() }
    }
}


//
//#Preview {
//    ProductDetails(
//        productID: 2,
//        productService: ProductService()
//    )}


//        comments:
//            - enum for status
//            - depend on error object not msg
//            - clean app arch ref
//            - sdk for localization
