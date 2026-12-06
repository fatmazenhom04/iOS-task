//
//  ProductVM.swift
//  FirstTask
//
//  Created by Fatma on 12/11/2026.
//

import SwiftUI
internal import Combine

@MainActor
class ProductViewModel: ObservableObject {
    
    private var fetchTask: Task<Void, Never>?
    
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
        
        fetchTask = Task {
            do {
                defer {isLoading=false}
                
                let productRes = try await productService.fetchProduct(
                    id: productID
                )
                product = productRes
                
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }
}
