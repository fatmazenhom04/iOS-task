//
//  ProductVM.swift
//  FirstTask
//
//  Created by Fatma on 12/11/2026.
//

import SwiftUI
internal import Combine

class ProductViewModel: ObservableObject {

        @Published var product: Product?
        @Published var isLoading = false
        @Published var errorMessage: String?
        @Published var quantity: Int = 1

        private let productService: ProductServiceProtocol
        private let productID: Int

        init(
            productID: Int,
            productService: ProductServiceProtocol
        ) {
            self.productID = productID
            self.productService = productService
        }

    func fetchProductDetails() {
        guard !isLoading else { return }

        isLoading = true
        errorMessage = nil

        productService.fetchProduct(
            id: productID
        ) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(let product):
                    self?.product = product
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
}
