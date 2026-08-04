//
//  CartManager.swift
//  NomNom
//
//  Created by Enchy Long on 2026-06-02.
//

import SwiftUI
import Combine

class CartManager: ObservableObject {
    @Published private(set) var products: [Product] = []
    @Published private(set) var total: Double = 0.00
    
    func addToCart(product: Product) {
        products.append(product)
        total += product.price
    }
    
    func removeFromCart(product: Product) {
        products = products.filter { $0.id != product.id }
        total -= product.price
    }
}
