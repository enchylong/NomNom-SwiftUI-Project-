//
//  ProductDetail.swift
//  NomNom
//
//  Created by Enchy Long on 2026-06-22.
//

import SwiftUI

struct ProductDetail: View {
    
    @EnvironmentObject var cartManager: CartManager
    var product: Product
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5, content: {
            // Navbar
            NavigationBarDetailView()
                .padding(.horizontal)
                .padding(.top)
                .padding()
            // Header
            HeaderDetailView(product: product)
                .padding(.horizontal)
            
            //Detail top part
            TopPartDetailView(product: product)
                .padding(.horizontal)
                .zIndex(1)

                
            //Detail bottom part
            VStack(alignment: .center, spacing: 0, content: {
                
                ScrollView(.vertical, showsIndicators: false, content:  {
                    Text(product.description)
                        .font(.system(.body, design: .rounded))
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.leading)
                })
            //quantity + favourite
            
            // add to cart
            Spacer()
            })
            .padding(.horizontal)
            .background(
                Color.white
                    .clipShape(CustomShape())
                    .padding(.top, -80) 
            )
        })// VStack
        .zIndex(0)
        .ignoresSafeArea(.all, edges: .all)
        .background(
            product.color.opacity(0.2)
                .ignoresSafeArea(.all, edges: .all)
        )
    }
}

#Preview {
    ProductDetail(product: productList[0])
        .environmentObject(CartManager())
}
