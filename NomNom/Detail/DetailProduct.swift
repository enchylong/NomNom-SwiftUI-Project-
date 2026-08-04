//
//  DetailProduct.swift
//  NomNom
//
//  Created by Enchy Long on 2026-07-08.
//

import SwiftUI

struct DetailProduct: View {
    let product: Product
    @State private var isFavourite: Bool = false
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Color.white.ignoresSafeArea()
            
            VStack(spacing: 0) {
                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        ProductImageheader(product: product)
                        
                        ProductInfoSession(
                            product: product,
                            isFavorited: $isFavourite
                        )
                    }
                    .padding(.bottom, 100)
                }
                .ignoresSafeArea(edges: .top)
            }
            
            BottomBar(product: product)
        }
        .navigationBarHidden(true)
    }
}

private struct ProductImageheader: View {
    let product: Product
    
    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .top){
                UnevenRoundedRectangle(bottomLeadingRadius: 64)
                    .fill(product.color.opacity(0.85))
                    .frame(height: geo.size.height)
                    .ignoresSafeArea(edges: .top)
                
                VStack{
                    HStack {
                        Button(action: {}) {
                            Image(systemName: "arrow.left")
                                .font(.system(size: 23, weight: .bold))
                                .foregroundColor(.black)
                                .padding(12)
                        }
                        
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 60)
                    
                    Spacer()
                    
                    Image(product.image)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 220)
                        .padding(.bottom, 20)
                    
                    Spacer()
                }
                
                Button(action: {}){
                    Image(systemName: "cart")
                        .font(.system(size: 25, weight:.semibold))
                        .foregroundColor(.black)
                        .padding(.horizontal, 30)
                        .padding(.top, 60)
                        .padding(.bottom, 26)
                        .background(
                            UnevenRoundedRectangle(bottomLeadingRadius: 50)
                                .fill(Color.white)
                        )
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                .ignoresSafeArea(edges: [.top, .trailing])
            }
        }
        .frame(height: UIScreen.main.bounds.height / 2)
    }
}

private struct ProductInfoSession: View {
    let product: Product
    @Binding var isFavorited: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text(product.name)
                    .font(.system(size: 26, weight: .bold))
                    .foregroundColor(.black)
                
                Spacer()
                
                Button(action: { isFavorited.toggle() }) {
                    Image(systemName: isFavorited ? "heart.fill" : "heart")
                        .font(.system(size: 16))
                        .foregroundColor(.white)
                        .padding(12)
                        .background(Circle().fill(product.color))
                        .shadow(color: product.color.opacity(0.6), radius: 8, x: 0, y: 3)
                }
            }
            
            Text(product.category)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.gray)
            
            if !product.description.isEmpty {
                Text(product.description)
                    .font(.system(size: 15))
                    .foregroundColor(.gray)
                    .lineSpacing(4)
            }
        }
        .padding(.horizontal, 24)
        .padding(.top, 24)
        .padding(.bottom, 16)
    }
}

private struct BottomBar: View {
    let product: Product
    
    var body: some View {
        HStack(alignment: .center) {
            Text("$\(product.price, specifier: "%.2f")")
                .font(.system(size: 28, weight: .bold))
                .foregroundColor(.black)
                .padding(.leading, 24)
            
            Spacer()
            
            GeometryReader { geo in
                Button(action: {}) {
                    ZStack {
                        UnevenRoundedRectangle(topLeadingRadius: 58)
                            .fill(product.color)
                            .ignoresSafeArea(edges: [.bottom, .trailing])
                        
                        Text("Add to cart")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.black)
                            .offset(y: geo.safeAreaInsets.bottom / 2)
                    }
                    .frame(width: geo.size.width, height: geo.size.height)
                }
            }
            .frame(width: UIScreen.main.bounds.width * 0.6, height: 56)
        }
        .background(
            Color.white
                .ignoresSafeArea(edges: .bottom)
        )
    }
}

#Preview {
    DetailProduct(product: productList[0])
}
