//  ProductList.swift
import SwiftUI

struct ProductListView: View {

    @StateObject var viewModel: ProductListViewModel
    @EnvironmentObject var lang: LanguageManager
    let makeDetailViewModel: (Int) -> ProductViewModel   // replaces productService

    var body: some View {
        NavigationStack {
            GeometryReader { geometry in
                VStack {
                    header
                    searchBar
                    productsScroll
                }
                .frame(width: geometry.size.width * 0.85)
                .frame(maxWidth: .infinity)
            }
            .navigationDestination(for: Int.self) { id in
                ProductDetails(viewModel: makeDetailViewModel(id))
            }
        }
        .task {
            if viewModel.products.isEmpty { viewModel.fetchProducts() }
        }
    }

    // MARK: - Header
    private var header: some View {
        VStack {
            HStack {
                Text("new_arrivals")
                    .font(.title).fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Button { lang.toggle() } label: {
                    Image(systemName: "globe").foregroundStyle(Color(.gray))
                }
            }
            Text("Discover our latest collection")
                .font(.system(size: 14))
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    // MARK: - Search bar
    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass").foregroundStyle(.secondary)
            TextField("Search products...", text: $viewModel.query, axis: .vertical)
                .lineLimit(1)
                .multilineTextAlignment(.leading)
                .id(lang.code)
        }
        .padding(12)
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .padding(.vertical)
    }

    // MARK: - List (one version for all iOS versions)
    private var productsScroll: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(viewModel.displayedProducts) { product in
                    NavigationLink(value: product.id) {
                        ProductCard(
                            product: product,
                            isFavorite: viewModel.favoriteIDs.contains(product.id),
                            onFavoriteTap: { viewModel.toggleFavorite(id: product.id) }
                        )
                    }
                    .buttonStyle(.plain)
                    .onAppear {
                        if product.id == viewModel.products.last?.id {
                            viewModel.fetchProducts()      // next page
                        }
                    }
                }
                footer
            }
        }
        .scrollIndicators(.hidden)
    }

    // MARK: - Loading, empty and error states
    @ViewBuilder
    private var footer: some View {
        if viewModel.isLoading || viewModel.isSearchLoading {
            ProgressView()
        } else if viewModel.noSearchResults {
            Text("No results for \"\(viewModel.activeQuery)\"")
                .foregroundStyle(.secondary)
        } else if let message = viewModel.errorMessage {
            VStack(spacing: 8) {
                Text(message).font(.caption).foregroundStyle(.secondary)
                if viewModel.activeQuery.isEmpty {
                    Button("Retry") { viewModel.fetchProducts() }
                }
            }
        }
    }
}
