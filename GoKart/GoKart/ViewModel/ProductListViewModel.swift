//
//  ProductListViewModel.swift
//  GoKart
//
//  Created by Naresh Kumar    on 06/01/26.
//

import SwiftUI
import Combine

@MainActor
final class ProductListViewModel: ObservableObject {

    @Published var products: [Product] = []
    @Published var isLoading = false

    func fetchProducts() async {
        isLoading = true
        do {
            let response = try await ProductService.fetchProducts()
            products = response.products
        } catch {
            print("Error fetching products:", error)
        }
        isLoading = false
    }
}
