//
//  ProductListVM.swift
//  FirstTask
//
//  Created by Fatma on 12/11/2026.
//

import SwiftUI
internal import Combine

@MainActor
class ProductListViewModel: ObservableObject {
    
    private var fetchTask: Task<Void, Never>?
    private var searchTask: Task<Void, Never>?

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
        searchTask?.cancel()
        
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

        searchTask = Task {
            defer {
                if activeQuery == text {
                    isSearchLoading = false
                }
            }
            
            
            do {
                let found = try await productService.searchProducts(query: text)
                
                guard activeQuery == text else { return }

                self.searchResults = found
                self.noSearchResults = found.isEmpty

            }
         catch is CancellationError {
                        // ignore
                    } catch let err as AppError {
                        self.searchResults = []
                        self.errorMessage = err.localizedDescription
                        self.error = err
                    } catch {
                        self.searchResults = []
                        errorMessage = AppError.unknown.localizedDescription
                        self.error = AppError.unknown
                    }
        }
    }

    func fetchProducts() {
        guard activeQuery.isEmpty, !isLoading, hasMoreProducts else { return }

        isLoading = true
        errorMessage = nil
        error = nil
        
        let currentSkip = skip
        let currentLimit = pageSize
        
        fetchTask = Task {
            defer { isLoading = false }
            
            do {
                let newProducts = try await productService.fetchProducts(limit:currentLimit,skip:currentSkip)
                
                guard activeQuery.isEmpty, !Task.isCancelled else { return }

                self.products.append(contentsOf: newProducts)
                self.skip += newProducts.count
                self.hasMoreProducts = newProducts.count == self.pageSize

            }
         catch is CancellationError {
                        // ignore
                    } catch let err as AppError {
                        errorMessage = err.localizedDescription
                        error = err
                    } catch {
                        errorMessage = AppError.unknown.localizedDescription
                        self.error = AppError.unknown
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
