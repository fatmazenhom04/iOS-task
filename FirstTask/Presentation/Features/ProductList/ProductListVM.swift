//
//  ProductListVM.swift
//  FirstTask
//
//  Created by Fatma on 12/11/2026.
//
//  Presentation/Features/ProductList/ProductListViewModel.swift
import SwiftUI
internal import Combine

@MainActor
final class ProductListViewModel: ObservableObject {

    // MARK: - Output (what the view reads)
    @Published private(set) var products: [ProductPresentable] = []
    @Published private(set) var searchResults: [ProductPresentable] = []
    @Published private(set) var isLoading = false
    @Published private(set) var isSearchLoading = false
    @Published private(set) var noSearchResults = false
    @Published private(set) var errorMessage: String?
    @Published private(set) var favoriteIDs: Set<Int>

    // MARK: - Input
    @Published var query = ""
    @Published private(set) var activeQuery = ""      // debounced and trimmed

    var displayedProducts: [ProductPresentable] {
        activeQuery.isEmpty ? products : searchResults
    }

    // MARK: - Dependencies and paging state
    private let getProducts: GetProductsUseCase
    private let searchUseCase: SearchProductsUseCase   // renamed: it clashed with the search method
    private let pageSize = 10
    private var skip = 0
    private var hasMore = true
    private var fetchTask: Task<Void, Never>?
    private var searchTask: Task<Void, Never>?
    private var cancellables = Set<AnyCancellable>()
    private let favoritesKey = "favoriteProductIDs"

    init(getProducts: GetProductsUseCase, searchProducts: SearchProductsUseCase) {
        self.getProducts = getProducts
        self.searchUseCase = searchProducts
        self.favoriteIDs = Set(UserDefaults.standard.array(forKey: "favoriteProductIDs") as? [Int] ?? [])

        $query
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .removeDuplicates()
            .debounce(for: .milliseconds(300), scheduler: DispatchQueue.main)
            .sink { [weak self] text in self?.handleQueryChange(text) }
            .store(in: &cancellables)
    }

    // MARK: - Pagination
    func fetchProducts() {
        guard activeQuery.isEmpty, !isLoading, hasMore else { return }
        isLoading = true
        errorMessage = nil
        let currentSkip = skip

        fetchTask = Task {
            defer { isLoading = false }
            do {
                let new = try await getProducts.execute(limit: pageSize, skip: currentSkip)
                guard !Task.isCancelled else { return }
                products.append(contentsOf: new.map(ProductPresentable.init))
                skip += new.count
                hasMore = new.count == pageSize
            } catch {
                guard !Task.isCancelled else { return }
                errorMessage = error.localizedDescription
            }
        }
    }

    // MARK: - Search
    private func handleQueryChange(_ text: String) {
        searchTask?.cancel()
        activeQuery = text
        errorMessage = nil
        noSearchResults = false

        guard !text.isEmpty else {
            searchResults = []
            isSearchLoading = false
            return
        }
        search(text)
    }

    private func search(_ text: String) {
        isSearchLoading = true
        searchTask = Task {
            do {
                let found = try await searchUseCase.execute(query: text).map(ProductPresentable.init)
                guard !Task.isCancelled, activeQuery == text else { return }
                searchResults = found
                noSearchResults = found.isEmpty
                isSearchLoading = false
            } catch {
                guard !Task.isCancelled, activeQuery == text else { return }
                searchResults = []
                errorMessage = error.localizedDescription
                isSearchLoading = false
            }
        }
    }

    // MARK: - Favorites
    func toggleFavorite(id: Int) {
        if favoriteIDs.contains(id) { favoriteIDs.remove(id) } else { favoriteIDs.insert(id) }
        UserDefaults.standard.set(Array(favoriteIDs), forKey: favoritesKey)
    }
}
