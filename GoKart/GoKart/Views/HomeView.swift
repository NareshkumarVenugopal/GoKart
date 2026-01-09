//
//  HomeView.swift
//  GoKart
//
//  Created by Naresh Kumar    on 06/01/26.
//

import SwiftUI

struct HomeView: View {
    let isActive: Bool

    var body: some View {
        NavigationStack {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 20) {
                    SearchBarView()
                    AutoCarouselView(isActive: isActive)
                    CategoriesHorizontalView()
                    ProductGridView()
                }
                .padding(.top)
            }
        }
    }
}



struct AutoCarouselView: View {
    let isActive: Bool
    let images = ["carousel_image_one", "carousel_image_two", "carousel_image_three"]

    @State private var index = 0
    @State private var timer: Timer?

    var body: some View {
        TabView(selection: $index) {
            ForEach(images.indices, id: \.self) { i in
                Image(images[i])
                    .resizable()
                    .scaledToFill()
                    .tag(i)
            }
        }
        .tabViewStyle(.page)
        .frame(height: 200)
        .onChange(of: isActive) { active in
            active ? startTimer() : stopTimer()
        }
        .onAppear {
            if isActive { startTimer() }
        }
    }

    private func startTimer() {
        stopTimer()
        timer = Timer.scheduledTimer(withTimeInterval: 3, repeats: true) { _ in
            index = (index + 1) % images.count
        }
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
}

struct CategoriesHorizontalView: View {
    let categories:[(title: String, icon: String, color: Color)] = [
        ("Go-Kart", "flag.checkered", .red),
        ("Racing", "speedometer", .blue),
        ("Tracks", "map", .green),
        ("Events", "calendar", .yellow)
    ]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(categories, id: \.0) { item in
                    CategoryCard(
                        title: item.title,
                        icon: item.icon,
                        color: item.color
                    )
                }
            }
            .padding(.horizontal)
        }
    }
}

struct ProductGridView: View {

    @StateObject private var viewModel = ProductListViewModel()

    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]

    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView("Loading products...")
                    .padding(.vertical, 40)
            } else {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(viewModel.products, id: \.id) { product in
                        NavigationLink {
                            ProductDetailView(product: product)
                        } label: {
                            ProductListCard(product: product)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
            }
        }
        .task {
            await viewModel.fetchProducts()
        }
    }
}

struct CategoryCard: View {
    let title: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(.blue)

            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
        }
        .frame(width: 100, height: 100)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(color.opacity(0.15))
        )
        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 4)
        .padding(.top, 10)
        .padding(.bottom, 10)
    }
}

struct ProductListCard: View {

    let product: Product

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            AsyncImage(url: URL(string: product.images.first ?? "")) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                Color(.systemGray5)
            }
            .frame(height: 120)
            .clipped()
            .cornerRadius(12)

            Text(product.title)
                .font(.headline)
                .lineLimit(2)

            Text("₹\(product.price, specifier: "%.2f")")
                .font(.subheadline)
                .fontWeight(.bold)
                .foregroundColor(.green)

            HStack(spacing: 4) {
                Image(systemName: "star.fill")
                    .foregroundColor(.yellow)
                    .font(.caption)
                Text("\(product.rating, specifier: "%.1f")")
                    .font(.caption)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.secondarySystemBackground))
        )
        .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 4)
    }
}

struct HomeView_Previews: PreviewProvider{
    static var previews: some View{
        HomeView(isActive: true)
    }
}
