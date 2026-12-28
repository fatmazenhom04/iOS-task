//
//  ProductListViewModelTests.swift
//  FirstTask
//
//  Created by Fatma on 06/12/2026.
//

import XCTest
@testable import FirstTask

@MainActor
final class ProductListViewModelTests: XCTestCase {

    private var service: MockProductService!
    private var sut: ProductListViewModel!
    private let favKey = "favoriteProductIDs"

    override func setUp() {
        super.setUp()
        UserDefaults.standard.removeObject(forKey: favKey)
        service = MockProductService()
        sut = ProductListViewModel(productService: service)
    }

    override func tearDown() {
        UserDefaults.standard.removeObject(forKey: favKey)
        sut = nil
        service = nil
        super.tearDown()
    }

    // MARK: - Fetching & pagination

    func test_fetchProducts_success_appendsProductsAndStopsLoading() async {
        service.fetchProductsHandler = { _, _ in makeProducts(1...10) }

        sut.fetchProducts()
        XCTAssertTrue(sut.isLoading)
        await waitUntil { !self.sut.isLoading }

        XCTAssertEqual(sut.products.map(\.id), Array(1...10))
        XCTAssertNil(sut.error)
        XCTAssertNil(sut.errorMessage)
    }

    func test_fetchProducts_fullPage_nextFetchUsesUpdatedSkip() async {
        service.fetchProductsHandler = { _, skip in makeProducts((skip + 1)...(skip + 10)) }

        sut.fetchProducts()
        await waitUntil { !self.sut.isLoading }
        sut.fetchProducts()
        await waitUntil { self.sut.products.count == 20 }

        XCTAssertEqual(service.fetchProductsCalls.map(\.skip), [0, 10])
        XCTAssertEqual(service.fetchProductsCalls.map(\.limit), [10, 10])
        XCTAssertEqual(sut.products.count, 20)
    }

    func test_fetchProducts_partialPage_stopsFurtherFetches() async {
        service.fetchProductsHandler = { _, _ in makeProducts(1...3) }

        sut.fetchProducts()
        await waitUntil { !self.sut.isLoading }
        sut.fetchProducts()   // should be ignored: no more pages
        try? await Task.sleep(for: .milliseconds(50))

        XCTAssertEqual(service.fetchProductsCalls.count, 1)
        XCTAssertEqual(sut.products.count, 3)
    }

    func test_fetchProducts_whileLoading_isIgnored() async {
        service.fetchProductsHandler = { _, _ in
            try await Task.sleep(for: .milliseconds(100))
            return makeProducts(1...10)
        }

        sut.fetchProducts()
        sut.fetchProducts()
        await waitUntil { !self.sut.isLoading }

        XCTAssertEqual(service.fetchProductsCalls.count, 1)
    }

    func test_fetchProducts_failure_setsErrorAndKeepsProductsEmpty() async {
        service.fetchProductsHandler = { _, _ in throw AppError.unknown }

        sut.fetchProducts()
        await waitUntil { !self.sut.isLoading }

        XCTAssertTrue(sut.products.isEmpty)
        XCTAssertNotNil(sut.error)
        XCTAssertNotNil(sut.errorMessage)
        XCTAssertFalse(sut.isLoading)
    }

    func test_fetchProducts_afterFailure_canRetry() async {
        service.fetchProductsHandler = { _, _ in throw AppError.unknown }
        sut.fetchProducts()
        await waitUntil { !self.sut.isLoading }

        service.fetchProductsHandler = { _, _ in makeProducts(1...10) }
        sut.fetchProducts()
        await waitUntil { self.sut.products.count == 10 }

        XCTAssertNil(sut.error)
        XCTAssertEqual(sut.products.count, 10)
    }

    // MARK: - Search

    func test_search_debouncesAndReturnsResults() async {
        service.searchHandler = { _ in makeProducts(1...2) }

        sut.query = "p"
        sut.query = "ph"
        sut.query = "phone"
        await waitUntil { self.sut.searchResults.count == 2 }

        XCTAssertEqual(service.searchCalls, ["phone"])   // only the last value fires
        XCTAssertEqual(sut.activeQuery, "phone")
        XCTAssertEqual(sut.displayedProducts.map(\.id), [1, 2])
        XCTAssertFalse(sut.noSearchResults)
    }

    func test_search_trimsWhitespace() async {
        service.searchHandler = { _ in makeProducts(1...1) }

        sut.query = "  phone  "
        await waitUntil { !self.sut.searchResults.isEmpty }

        XCTAssertEqual(service.searchCalls, ["phone"])
    }

    func test_search_noResults_setsNoSearchResults() async {
        service.searchHandler = { _ in [] }

        sut.query = "zzz"
        await waitUntil { self.sut.noSearchResults }

        XCTAssertTrue(sut.noSearchResults)
        XCTAssertTrue(sut.displayedProducts.isEmpty)
        XCTAssertFalse(sut.isSearchLoading)
    }

    func test_search_failure_clearsResultsAndSetsError() async {
        service.searchHandler = { _ in throw AppError.unknown }

        sut.query = "phone"
        await waitUntil { self.sut.error != nil }

        XCTAssertNotNil(sut.error)
        XCTAssertTrue(sut.searchResults.isEmpty)
        XCTAssertFalse(sut.isSearchLoading)
    }

    func test_clearingQuery_resetsSearchStateAndShowsProductsAgain() async {
        service.fetchProductsHandler = { _, _ in makeProducts(1...10) }
        sut.fetchProducts()
        await waitUntil { !self.sut.isLoading }

        service.searchHandler = { _ in makeProducts(100...101) }
        sut.query = "phone"
        await waitUntil { !self.sut.searchResults.isEmpty }

        sut.query = ""
        await waitUntil { self.sut.activeQuery.isEmpty }

        XCTAssertTrue(sut.searchResults.isEmpty)
        XCTAssertFalse(sut.isSearchLoading)
        XCTAssertEqual(sut.displayedProducts.count, 10)
    }

    func test_search_staleResponseIsDiscarded() async {
        service.searchHandler = { q in
            if q == "a" {
                try await Task.sleep(for: .milliseconds(500))
                return [makeProduct(id: 1)]
            }
            return [makeProduct(id: 2)]
        }

        sut.query = "a"
        await waitUntil { self.service.searchCalls.count == 1 }
        sut.query = "b"
        await waitUntil { self.sut.searchResults.map(\.id) == [2] }
        try? await Task.sleep(for: .milliseconds(600))   // let the stale "a" call finish

        XCTAssertEqual(sut.searchResults.map(\.id), [2])
    }

    func test_fetchProducts_whileSearchActive_isIgnored() async {
        service.searchHandler = { _ in makeProducts(1...2) }
        sut.query = "phone"
        await waitUntil { !self.sut.searchResults.isEmpty }

        sut.fetchProducts()

        XCTAssertTrue(service.fetchProductsCalls.isEmpty)
    }

    // MARK: - Favorites

    func test_toggleFavorite_addsThenRemoves() {
        let product = makeProduct(id: 5)

        sut.toggleFavorite(product: product)
        XCTAssertEqual(sut.favoriteProductIDs, [5])

        sut.toggleFavorite(product: product)
        XCTAssertTrue(sut.favoriteProductIDs.isEmpty)
    }

    func test_toggleFavorite_persistsToUserDefaults() {
        sut.toggleFavorite(product: makeProduct(id: 5))
        sut.toggleFavorite(product: makeProduct(id: 7))

        XCTAssertEqual(UserDefaults.standard.array(forKey: favKey) as? [Int], [5, 7])
    }

    func test_init_loadsFavoritesFromUserDefaults() {
        UserDefaults.standard.set([1, 2, 3], forKey: favKey)

        let vm = ProductListViewModel(productService: service)

        XCTAssertEqual(vm.favoriteProductIDs, [1, 2, 3])
    }
}
