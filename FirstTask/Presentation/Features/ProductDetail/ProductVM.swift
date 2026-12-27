//
//  ProductVM.swift
//  FirstTask
//
//  Created by Fatma on 12/11/2026.
//

import SwiftUI
internal import Combine

@MainActor
final class ProductViewModel: ObservableObject {
    
    enum State {
        case loading
        case loaded(ProductDetailPresentable)
        case failed(String)
    }
    
    @Published private(set) var state: State = .loading
    @Published var quantity: Int = 1
    
    private let id: Int
    private let getDetail: GetProductDetailUseCase

    init(id: Int, getDetail: GetProductDetailUseCase) {
        self.id = id
        self.getDetail = getDetail
    }

    func load() async {
        if case .loaded = state { return }
        state = .loading
        do {
            let product = try await getDetail.execute(id: id)
            state = .loaded(ProductDetailPresentable(product))
        } catch {
            guard !Task.isCancelled else { return }
            state = .failed(error.localizedDescription)
        }
    }
    
    func increment() { quantity += 1 }
    func decrement() { quantity = max(1, quantity - 1) }

}
