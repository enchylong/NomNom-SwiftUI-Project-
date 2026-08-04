//
//  Home.swift
//  NomNom
//
//  Created by Enchy Long on 2026-05-27.
//

import SwiftUI
import FirebaseAuth

struct Home: View {
    // category view properties
    @EnvironmentObject var cartManager: CartManager
    @State var selectedCategory = "Choco"
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack {
                    HStack {
                        Text("Order From The best of **Snack**")
                            .font(.system(size: 30))
                            .padding(.trailing)
                        
                        Spacer()
                        
                        Image(systemName: "arrow.left")
                            .imageScale(.large)
                            .padding()
                            .frame(width: 70, height: 90)
                            .overlay(RoundedRectangle(cornerRadius: 50).stroke().opacity(0.4))
                        
                    }
                    .padding(.horizontal, 30)
                    .padding(.top, 1)
                    .padding(.bottom, 40)
                    // Category list
                    CategoryListView
                    
                    // Cotegory List
                    HStack {
                        Text ("Choco Collections")
                            .font(.system(size: 24))
                        
                        Spacer()
                        
                        NavigationLink {
                            CollectionView()
                                .environmentObject(cartManager)
                        } label: {
                            Image(systemName: "arrow.right")
                                .imageScale(.large)
                        }
                        .foregroundColor(.black)
                        
                    }
                    .padding(.horizontal, 30)
                    .padding(.vertical, 15)
                    
                    // Product List
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            ForEach(productList, id: \.id) { item in
                                ProductCardView(product: item)
                                    .environmentObject(cartManager)
                            }
                        }
                    }
                }
            }
        }
    }
        var CategoryListView: some View {
            
        HStack{
            ScrollView(.horizontal, showsIndicators: false){
                HStack {
                    ForEach(categoryList, id: \.id) { item in
                        Button {
                            selectedCategory = item.title
                        } label: {
                            HStack {
                                if item.title != "All" {
                                    Image(item.icon)
                                        .foregroundColor(selectedCategory == item.title ? .yellow : .black)
                                }
                                
                                Text(verbatim: item.title)
                            }
                            .padding(20)
                            .background(selectedCategory == item.title ? .black : .gray.opacity(0.1))
                            .foregroundColor(selectedCategory == item.title ? .white : .black)
                            .clipShape(Capsule())
                            
                        }
                    }
                }
                .padding(.horizontal, 30)
            }
        }
    }

}

// product card view

struct ProductCardView: View {
    
    @EnvironmentObject var cartManager: CartManager
    
    var product: Product
    
    var body: some View {
        ZStack{
            ZStack {
                Image(product.image)
                    .resizable()
                    .scaledToFit()
                    .padding(.trailing, -200)
                    .rotationEffect(Angle(degrees: 30))
                
                VStack(alignment: .leading, content: {
                    Text(product.name)
                        .font(.system(size: 30, weight: .semibold))
                    
                    Text(product.category)
                        .font(.callout)
                        .padding()
                        .background(.white.opacity(0.5))
                        .clipShape(Capsule())
                    
                    Spacer()
                    
                    
                    
                    HStack {
                        Text("$\(product.price, specifier: "%.2f")")
                            .font(.system(size: 24, weight: .semibold))
                        
                        Spacer()
                        
                        Button {
                            cartManager.addToCart(product: product)
                        } label: {
                            Image(systemName: "basket")
                                .imageScale(.large)
                                .frame(width: 90, height: 68)
                                .background(.black)
                                .clipShape(Capsule())
                                .foregroundColor(Color.white)
                            
                        }
                        .padding(.horizontal, 1)
                        
                    }
                    .padding(.leading)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .frame(maxHeight: 80)
                    .background(.white.opacity(0.6))
                    .clipShape(Capsule())
                    
                })
                .padding(30)
                .frame(width: 336, height: 422)
                
            }
            .padding()
            .frame(width: 336, height: 422)
            .background(product.color.opacity(0.2))
            .clipShape(.rect(cornerRadius: 57))
            .padding(.leading, 20)
            
            
            
        }
    }
}

#Preview {
    Home()
        .environmentObject(CartManager())
}
