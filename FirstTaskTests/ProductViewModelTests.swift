//
//  ProductViewModelTests.swift
//  FirstTask
//
//  Created by Fatma on 06/12/2026.
//

import XCTest
@testable import FirstTask

@MainActor
final class ProductViewModelTests: XCTestCase {

    private var service: MockProductService!

    override func setUp() {
        super.setUp()
        service = MockProductService()
    }

    private func makeSUT(id: Int = 1) -> ProductViewModel {
        ProductViewModel(productID: id, productService: service)
    }

    func test_initialState() {
        let sut = makeSUT()

        XCTAssertNil(sut.product)
        XCTAssertFalse(sut.isLoading)
        XCTAssertNil(sut.errorMessage)
        XCTAssertEqual(sut.quantity, 1)
    }

    func test_fetchProductDetails_success_setsProduct() async {
        service.fetchProductHandler = { id in makeProduct(id: id) }
        let sut = makeSUT(id: 42)

        sut.fetchProductDetails()
        await waitUntil { sut.product != nil }

        XCTAssertEqual(sut.product?.id, 42)
        XCTAssertEqual(service.fetchProductCalls, [42])
        XCTAssertNil(sut.errorMessage)
        await waitUntil { !sut.isLoading }
        XCTAssertFalse(sut.isLoading)
    }

    func test_fetchProductDetails_failure_setsErrorMessage() async {
        service.fetchProductHandler = { _ in throw AppError.unknown }
        let sut = makeSUT()

        sut.fetchProductDetails()
        await waitUntil { sut.errorMessage != nil }

        XCTAssertNil(sut.product)
        XCTAssertNotNil(sut.errorMessage)
        await waitUntil { !sut.isLoading }
        XCTAssertFalse(sut.isLoading)
    }

    func test_fetchProductDetails_whileLoading_isIgnored() async {
        service.fetchProductHandler = { id in
            try await Task.sleep(for: .milliseconds(100))
            return makeProduct(id: id)
        }
        let sut = makeSUT()

        sut.fetchProductDetails()
        sut.fetchProductDetails()
        await waitUntil { sut.product != nil }

        XCTAssertEqual(service.fetchProductCalls.count, 1)
    }

    func test_fetchProductDetails_retryAfterFailure_clearsError() async {
        service.fetchProductHandler = { _ in throw AppError.unknown }
        let sut = makeSUT()
        sut.fetchProductDetails()
        await waitUntil { sut.errorMessage != nil && !sut.isLoading }

        service.fetchProductHandler = { id in makeProduct(id: id) }
        sut.fetchProductDetails()
        await waitUntil { sut.product != nil }

        XCTAssertNil(sut.errorMessage)
        XCTAssertNotNil(sut.product)
    }
}
