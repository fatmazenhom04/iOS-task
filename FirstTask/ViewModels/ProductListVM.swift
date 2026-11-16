//
//  ProductListVM.swift
//  FirstTask
//
//  Created by Fatma on 12/11/2026.
//

import SwiftUI
internal import Combine

class ProductListViewModel: ObservableObject {

    @Published var products: [Product] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var favoriteProductIDs: [Int] = []

    private let productService: ProductServiceProtocol
    private let pageSize = 10

    private var skip = 0
    private var hasMoreProducts = true

    init(productService: ProductServiceProtocol) {
        self.productService = productService
        
        self.favoriteProductIDs = UserDefaults.standard.array(forKey: "favoriteProductIDs") as? [Int] ?? []
    }

    func fetchProducts() {
        guard !isLoading && hasMoreProducts else { return }

        isLoading = true
        errorMessage = nil

        productService.fetchProducts(
            limit: pageSize,
            skip: skip
        ) { [weak self] result in

            DispatchQueue.main.async {
                guard let self = self else { return }

                self.isLoading = false

                switch result {
                case .success(let newProducts):
                    self.products.append(contentsOf: newProducts)
                    self.skip += newProducts.count
                    self.hasMoreProducts = newProducts.count == self.pageSize

                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }
    
    func toggleFavorite(product: Product) {
        if favoriteProductIDs.contains(product.id) {
            favoriteProductIDs.removeAll(where: { $0 == product.id })
        } else {
            favoriteProductIDs.append(product.id)
        }
        
        UserDefaults.standard.set(favoriteProductIDs, forKey: "favoriteProductIDs")
    }
}
