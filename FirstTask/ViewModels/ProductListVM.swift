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
    
    @Published var query: String = ""
    @Published private(set) var activeQuery: String = ""   // debounced, trimmed
    @Published var searchResults: [Product] = []
    @Published var isSearchLoading = false
    @Published var noSearchResults: Bool = false
    
    @Published var error: AppError?


    private let productService: ProductServiceProtocol
    private let pageSize = 10

    private var skip = 0
    private var hasMoreProducts = true
    
    private var cancellables = Set<AnyCancellable>()
    
    var displayedProducts: [Product] {
            activeQuery.isEmpty ? products : searchResults
        }

    init(productService: ProductServiceProtocol) {
        self.productService = productService
        
        self.favoriteProductIDs = UserDefaults.standard.array(forKey: "favoriteProductIDs") as? [Int] ?? []
        
        $query
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .removeDuplicates()
            .debounce(for: .milliseconds(300), scheduler: DispatchQueue.main)
            .sink { [weak self] text in self?.handleQueryChange(text) }
            .store(in: &cancellables)
    }
    
    private func handleQueryChange(_ text: String) {
        activeQuery = text
        errorMessage = nil
        noSearchResults = false
        error = nil

        guard !text.isEmpty else {
            searchResults = []
            isSearchLoading = false
            return
        }
        searchProducts(text)
    }

    private func searchProducts(_ text: String) {
        isSearchLoading = true

        productService.searchProducts(query: text) { [weak self] result in
            DispatchQueue.main.async {
                guard let self = self, self.activeQuery == text else { return } // stale response

                self.isSearchLoading = false

                switch result {
                case .success(let found):
                    self.searchResults = found
                    self.noSearchResults = found.isEmpty
                case .failure(let error):
                    self.searchResults = []
                    self.errorMessage = error.localizedDescription
                    self.error = error
                }
            }
        }
    }

    func fetchProducts() {
        guard activeQuery.isEmpty, !isLoading, hasMoreProducts else { return }

        isLoading = true
        errorMessage = nil
        error = nil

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
                    self.error = error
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
