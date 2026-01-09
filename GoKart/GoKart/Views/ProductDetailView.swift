//
//  ProductDetailView.swift
//  GoKart
//
//  Created by Naresh Kumar    on 06/01/26.
//

import SwiftUI

struct ProductDetailView: View {

    let product: Product
    @EnvironmentObject var cartVM: CartViewModel
    @State private var navigateToCart = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                // MARK: - Images
                TabView {
                    ForEach(product.images, id: \.self) { url in
                        AsyncImage(url: URL(string: url)) { image in
                            image
                                .resizable()
                                .scaledToFill()
                        } placeholder: {
                            Color(.systemGray5)
                        }
                    }
                }
                .frame(height: 250)
                .tabViewStyle(.page)

                // MARK: - Title & Price
                VStack(alignment: .leading, spacing: 8) {
                    Text(product.title)
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("₹\(product.price, specifier: "%.2f")")
                        .font(.title3)
                        .foregroundColor(.green)

                    HStack {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        Text("\(product.rating, specifier: "%.1f")")
                    }
                }

                Divider()

                // MARK: - Description
                Text("Description")
                    .font(.headline)

                Text(product.description)
                    .font(.body)
                    .foregroundColor(.secondary)

                Divider()

                // MARK: - Product Info
                Group {
                    InfoRow(title: "Category", value: product.category)
                    InfoRow(title: "Stock", value: "\(product.stock)")
                    InfoRow(title: "SKU", value: product.sku)
                    InfoRow(title: "Weight", value: "\(product.weight) kg")
                    InfoRow(title: "Dimensions", value: product.dimensions.formattedDimensions)
                    InfoRow(title: "Tags", value: product.formattedTags)
                }

                if let warranty = product.warrentyInformation {
                    InfoRow(title: "Warranty", value: warranty)
                }

                if let shipping = product.shippingInformation {
                    InfoRow(title: "Shipping", value: shipping)
                }

                if let availability = product.availabilityStatus {
                    InfoRow(title: "Availability", value: availability)
                }

                Divider()

                // MARK: - Reviews
                Text("Reviews")
                    .font(.headline)

                ForEach(product.reviews, id: \.comment) { review in
                    ReviewCard(review: review)
                }
            }
            .padding()
        }
        Divider()
        HStack(spacing: 12){
            Button {
                cartVM.addToCart(product: product)
            } label: {
                Text("Add to Cart")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.orange)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            Button {
                cartVM.addToCart(product: product)
                navigateToCart = true
            } label: {
                Text("Buy Now")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
        }
        .padding()
        .navigationDestination(isPresented: $navigateToCart) {
            CartView()
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
