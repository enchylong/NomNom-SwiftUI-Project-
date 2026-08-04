//
//  CardView.swift
//  NomNom
//
//  Created by Enchy Long on 2026-06-02.
//

import SwiftUI
import Firebase
import FirebaseFirestore
import FirebaseAuth

struct CardView: View {
    
    @EnvironmentObject var cartManager: CartManager
    @Environment(\.presentationMode) var mode
    
    var body: some View {
        NavigationView{
            ScrollView {
                VStack {
                    HStack {
                        Text("Cart")
                            .font(.system(size: 30))
                            .padding(.trailing)
                        
                        Spacer()
                        
                        Button {
                            mode.wrappedValue.dismiss()
                        } label: {
                            Text("\(cartManager.products.count)")
                            
                                .imageScale(.large)
                                .padding()
                                .frame(width: 70, height: 90)
                                .background(.yellow.opacity(0.5))
                                .clipShape(Capsule())
                        }
                        .foregroundColor(.black)
                        
                        Button {
                            mode.wrappedValue.dismiss()
                        } label: {
                            Image(systemName: "arrow.left")
                                .imageScale(.large)
                                .padding()
                                .frame(width: 70, height: 90)
                                .overlay(RoundedRectangle(cornerRadius: 50).stroke().opacity(0.4))
                            
                        }
                        .foregroundColor(.black)
                    }
                    .padding(30)
                    
                    // cart product
                    VStack (spacing: 20) {
                        ForEach(cartManager.products, id: \.id) {item in
                            CartProductView(product: item)
                        }
                    }
                    .padding(.horizontal)
                    //
                    // total amount card
                    
                    VStack (alignment: .leading){
                        HStack {
                            Text("Delivery Amount")
                            Spacer()
                            Text("Free")
                                .font(.system(size: 24, weight: .semibold))
                        }
                        
                        Divider()
                        
                        Text("Total Amount")
                            .font(.system(size: 24))
                        
                        Text("$\(cartManager.total, specifier: "%.2f")")
                            .font(.system(size: 36, weight: .semibold))
                    }
                    .padding(30)
                    .frame(maxWidth: .infinity)
                    .background(.yellow.opacity(0.5))
                    .clipShape(.rect(cornerRadius: 30))
                    .padding()
                    
                    //button to make payment
                    
                    Button(action: {
                        print("🔵 Button tapped")
                        print("🔵 Cart count: \(cartManager.products.count)")
                        print("🔵 Total: \(cartManager.total)")
                        print("🔵 Current user: \(Auth.auth().currentUser?.email ?? "nil")")
                        self.AddOrder(cart: self.cartManager.products, totalPrice: self.cartManager.total)
                    }, label: {
                        Text("Make Payment")
                            .frame(maxWidth: .infinity)
                            .frame(height: 80)
                            .background(.yellow.opacity(0.5))
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(Color.black)
                            .clipShape(Capsule())
                            .padding()
                        
                    })
                }
            }
        }
        .navigationBarHidden(true)
    }
    
    func AddOrder(cart: [Product], totalPrice: Double) {
        let db = Firestore.firestore()
        
        guard let user = Auth.auth().currentUser else {
            print("No user logged in")
            return
        }
        
        let items = cart.map { item in
            [
                "productId": item.id.uuidString,
                "name": item.name,
                "unitPrice": item.price
            ] as [String: Any]
        }
        
        let order: [String: Any] = [
            "userId": user.uid,
            "userEmail": user.email ?? "",
            "totalPrice": totalPrice,
            "status": "pending",
            "createdAt": Timestamp(date: Date()),
            "items": items
        ]
        
        db.collection("orders").document().setData(order) { error in
            if let error = error {
                print("Error: \(error.localizedDescription)")
            } else {
                print("Order placed!")
            }
        }
    }
}

#Preview {
    CardView()
        .environmentObject(CartManager())
    
}
// Cart product view

struct CartProductView: View {
    var product: Product
    
    var body : some View {
        HStack (alignment: .center, spacing: 20){
            Image(product.image)
                .resizable()
                .scaledToFit()
                .padding()
                .frame(width: 80, height: 80)
                .background(.gray.opacity(0.1))
                .clipShape(Capsule())
            
            VStack(alignment: .leading, content: {
                Text("\(product.name)")
                    .font(.headline)
                
                
                Text(product.category)
                    .font(.callout)
                    .opacity(0.5)
            })
            Spacer()
            
            Text("$\(product.price, specifier: "%.2f")")
                .padding()
                .background(.yellow.opacity(0.5))
                .clipShape(Capsule())
                
            
        }
    }
}
