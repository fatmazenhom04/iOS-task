//
//  TestHelpers.swift
//  FirstTask
//
//  Created by Fatma on 06/12/2026.
//

// TestHelpers.swift
import Foundation
@testable import FirstTask

func makeProduct(id: Int) -> Product {
    Product(
        id: id,
        title: "Product \(id)",
        price: 9.99,
        productDescription: "Description \(id)",
        category: "test",
        image: "https://example.com/\(id).png",
        rating: 4.5
    )
}

func makeProducts(_ range: ClosedRange<Int>) -> [Product] {
    range.map(makeProduct)
}

/// Polls until the condition is true or the timeout hits (VMs spawn Tasks internally).
@MainActor
func waitUntil(timeout: TimeInterval = 2, _ condition: @MainActor () -> Bool) async {
    let deadline = Date().addingTimeInterval(timeout)
    while !condition() && Date() < deadline {
        try? await Task.sleep(for: .milliseconds(10))
    }
}
