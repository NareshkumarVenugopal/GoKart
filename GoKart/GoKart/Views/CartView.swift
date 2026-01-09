//
//  CartView.swift
//  GoKart
//
//  Created by Naresh Kumar    on 06/01/26.
//

import SwiftUI

struct CartView: View {

    @EnvironmentObject var cartVM: CartViewModel

    var body: some View {
        VStack {
            if cartVM.items.isEmpty {
                Text("Your cart is empty")
                    .foregroundColor(.secondary)
            } else {
                List {
                    ForEach(cartVM.items) { item in
                        HStack {
                            Text(item.product.title)
                                .lineLimit(1)
                            Spacer()
                            Text("x\(item.quantity)")
                        }
                    }
                    .onDelete { indexSet in
                        indexSet.map { cartVM.items[$0] }.forEach(cartVM.remove)
                    }
                }

                VStack(spacing: 12) {
                    HStack {
                        Text("Total")
                        Spacer()
                        Text("₹\(cartVM.totalPrice, specifier: "%.2f")")
                            .fontWeight(.bold)
                    }
                    Button {
                        print("Proceed to checkout")
                    } label: {
                        Text("Checkout")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Cart")
    }
}


