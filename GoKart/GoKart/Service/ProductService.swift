//
//  ProductService.swift
//  GoKart
//
//  Created by Naresh Kumar    on 06/01/26.
//

import Foundation

enum APIError: Error {
    case invalidURL
    case invalidResponse
}

struct ProductService {

    static func fetchProducts(session: URLSession = .shared) async throws -> ProductListResponse {
        guard let url = URL(string: "https://dummyjson.com/products") else {
            throw APIError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw APIError.invalidResponse
        }

        return try JSONDecoder().decode(ProductListResponse.self, from: data)
    }
}
