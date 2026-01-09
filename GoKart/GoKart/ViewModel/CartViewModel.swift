//
//  CartViewModel.swift
//  GoKart
//
//  Created by Naresh Kumar    on 06/01/26.
//

import SwiftUI
import Combine

@MainActor
final class CartViewModel: ObservableObject {

    @Published var items: [CartItem] = []

    var totalPrice: Double {
        items.reduce(0) { $0 + ($1.product.price * Double($1.quantity)) }
    }

    func addToCart(product: Product) {
        if let index = items.firstIndex(where: { $0.product.id == product.id }) {
            items[index].quantity += 1
        } else {
            items.append(CartItem(product: product, quantity: 1))
        }
    }

    func remove(item: CartItem) {
        items.removeAll { $0.id == item.id }
    }

    func clearCart() {
        items.removeAll()
    }
    
    func isValidEmail(_ email: String) -> Bool{
        return true
    }
    
    func fetchData(completion: @escaping (String) -> Void) {
        DispatchQueue.global().asyncAfter(deadline: .now() + 1) {
            completion("Success")
        }
    }
    
    func oddOrEven(num: Int) -> String{
        if(num % 2 == 0){
            return "EVEN"
        }else{
            return "ODD"
        }
    }

}


