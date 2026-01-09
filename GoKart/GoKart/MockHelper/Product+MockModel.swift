//
//  Product+MockModel.swift
//  GoKart
//
//  Created by Naresh Kumar    on 07/01/26.
//

import Foundation

extension Review {
    static let mockReviews: [Review] = [
        Review(
            rating: 5,
            comment: "Excellent product",
            date: "2026-01-01",
            reviewerName: "Rahul",
            reviewerEmail: "rahul@test.com"
        )
    ]
}

extension Dimensions {
    static let mock = Dimensions(
        width: 25,
        height: 15,
        depth: 10
    )
}

extension Product {
    static let mock = Product(
        id: 1,
        title: "Kitchen Storage Box",
        images: [],
        description: "Durable storage box",
        category: "Kitchen",
        price: 499,
        discountPercentage: 10,
        rating: 4.5,
        stock: 50,
        tags: ["Kitchen", "Storage"],
        sku: "KIT-001",
        weight: 500,
        dimensions: .mock,
        warrentyInformation: nil,
        shippingInformation: nil,
        availabilityStatus: "In Stock",
        reviews: Review.mockReviews
    )
}

extension ProductListResponse {
    static let mock = ProductListResponse(
        total: 1,
        skip: 0,
        limit: 10,
        products: [.mock]
    )
}

