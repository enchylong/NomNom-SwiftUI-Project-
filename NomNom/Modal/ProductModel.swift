//
//  ProductModel.swift
//  NomNom
//
//  Created by Enchy Long on 2026-06-01.
//

import SwiftUI

struct CartItem {
    var product: Product
    var quantity: Int
    
    var totalPrice: Double {
        product.price * Double(quantity)
    }
}

//product model
struct Product: Identifiable {
    var id: UUID = .init()
    var name: String
    var category: String
    var image: String
    var color: Color
    var price: Double
    var description: String
}

// sample product
var productList = [
    Product(name: "Good Source", category: "Choco", image: "smartnsweet01", color: .pink, price: 3.14, description: "Rich, velvety chocolate that melts the moment it hits your tongue. Made with premium cocoa for a treat that feels indulgent every single time."),
    Product(name: "Unreal Muffins", category: "Choco", image: "nucao01", color: .purple, price: 8, description: "Perfectly crispy, impossibly addictive. Each chip is seasoned to perfection for a satisfying crunch you won't be able to stop at just one."),
    Product(name: "Twister Chips", category: "Chips", image: "choebites01", color: .red, price: 8, description: ""),
    Product(name: "Twister Chips", category: "Chips", image: "scotts01", color: .green, price: 8, description: ""),
    Product(name: "Regular Nature", category: "Chips", image: "truFru01", color: .yellow, price: 8, description: ""),
    Product(name: "Dark Russet", category: "Chips", image: "image 1", color: .brown, price: 8, description: ""),
    Product(name: "Good Source", category: "Chips", image: "image 1", color: .orange, price: 8, description: ""),
    Product(name: "Deep River", category: "Chips", image: "image 1", color: .purple, price: 8, description: "")
]
