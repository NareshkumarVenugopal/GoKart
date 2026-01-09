//
//  CartModel.swift
//  GoKart
//
//  Created by Naresh Kumar    on 06/01/26.
//

import Foundation

struct CartItem: Identifiable {
    let id = UUID()
    let product: Product
    var quantity: Int
}
