import SwiftUI
import FirebaseAuth
import FirebaseCore

struct Entry: View {
    @StateObject var cartManager = CartManager()
    @State private var isLoggedIn: Bool = Auth.auth().currentUser != nil
    @State private var showCart = false
    @State private var selectedProduct: Product? = nil
    
    var body: some View {
        if isLoggedIn {
            // show the main app
            NavigationView {
                ZStack(alignment: .bottom) {
                    Home()
                        .environmentObject(cartManager)
                    
                    if cartManager.products.count > 0 {
                        HStack(spacing: 30) {
                            Button(action: {
                                showCart = true
                            }) {
                                HStack(spacing: 30) {
                                    Text("\(cartManager.products.count)")
                                        .padding()
                                        .background(.yellow)
                                        .clipShape(Circle())
                                        .foregroundStyle(.black)
                                    
                                    VStack(alignment: .leading) {
                                        Text("Cart")
                                            .font(.system(size: 26, weight: .semibold))
                                        Text("\(cartManager.products.count) Item")
                                            .font(.system(size: 18))
                                    }
                                }
                            }
                            .buttonStyle(.plain)
                            
                            Spacer()
                            
                            ForEach(Array(cartManager.products.enumerated()), id: \.element.name) { index, product in
                                Button(action: {
                                    print("Tapped product: \(product.name)")
                                    selectedProduct = product
                                }) {
                                    Image(product.image)
                                        .resizable()
                                        .scaledToFit()
                                        .padding(8)
                                        .frame(width: 60, height: 60)
                                        .background(.white)
                                        .clipShape(Circle())
                                        .contentShape(Circle())
                                        .padding(.leading, -60)
                                }
                                .buttonStyle(.plain)
                                .zIndex(Double(cartManager.products.count - index))
                            }
                        }
                        .padding(30)
                        .frame(width: .infinity, height: 120)
                        .background(.black)
                        .clipShape(.rect(topLeadingRadius: 60, topTrailingRadius: 60))
                        .foregroundStyle(.white)
                    }
                }
                .background(
                    Group {
                        NavigationLink(
                            destination: CardView().environmentObject(cartManager),
                            isActive: $showCart
                        ) { EmptyView() }
                        
                        NavigationLink(
                            destination: Group {
                                if let selectedProduct {
                                    DetailProduct(product: selectedProduct)
                                }
                            },
                            isActive: Binding(
                                get: { selectedProduct != nil },
                                set: { active in
                                    if !active { selectedProduct = nil }
                                }
                            )
                        ) { EmptyView() }
                    }
                )
                .edgesIgnoringSafeArea(.bottom)
            }
            .navigationBarHidden(true)
            .edgesIgnoringSafeArea(.bottom)
            
        } else {
            // show login screen
            LoginView(onSuccessLogin: {
                DispatchQueue.main.async {
                    isLoggedIn = true
                }
            })
        }
    }
}

#Preview {
    if FirebaseApp.app() == nil {
        FirebaseApp.configure()
    }
    return Entry()
}
