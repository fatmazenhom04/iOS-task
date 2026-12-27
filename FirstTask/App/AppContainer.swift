//
//  AppConatainer.swift
//  FirstTask
//
//  Created by Fatma on 23/12/2026.
//

import Foundation

@MainActor
final class AppContainer {
    private let repository: ProductRepository = ProductRepositoryImpl(
        remote: ProductRemoteDataSourceImpl()
    )

    func makeListViewModel() -> ProductListViewModel {
        ProductListViewModel(
            getProducts: GetProductsUseCase(repository: repository),
            searchProducts: SearchProductsUseCase(repository: repository)
        )
    }

    func makeDetailViewModel(id: Int) -> ProductViewModel {
        ProductViewModel(
            id: id,
            getDetail: GetProductDetailUseCase(repository: repository)
        )
    }
}
