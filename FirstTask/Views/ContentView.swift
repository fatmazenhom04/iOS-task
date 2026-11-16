//
//  ContentView.swift
//  FirstTask
//
//  Created by Fatma on 09/11/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            ProductList(productService: ProductService())
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
