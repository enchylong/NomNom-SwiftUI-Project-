//
//  TopPartDetailView.swift
//  NomNom
//
//  Created by Enchy Long on 2026-06-23.
//

import SwiftUI

struct TopPartDetailView: View {
    var product: Product
    // mark: - property
    @State private var isAnimating: Bool = false
    // mark: - body
    
    var body: some View {
        HStack(alignment: .center, spacing: 6, content: {
            VStack(alignment: .leading, spacing: 6, content: {
                Text("Price")
                    .fontWeight(.semibold)
                
                Text("$\(product.price, specifier: "%.2f")")
                    .font(.largeTitle)
                    .fontWeight(.black)
                    .scaleEffect(1.35, anchor: .leading)
            })
            .offset(y: isAnimating ? -50 : -75)
            Spacer()
            
            // image
            Image(product.image)
                .resizable()
                .scaledToFit()
                .offset(y: isAnimating ? 0 : -35)
        })//hstack
        .onAppear (perform: {
            withAnimation(.easeOut(duration: 0.75)) {
                isAnimating.toggle()
            }
        })
    }
}

#Preview {
    TopPartDetailView(product: productList[0])
        .previewLayout(.sizeThatFits)
        .padding()
}
