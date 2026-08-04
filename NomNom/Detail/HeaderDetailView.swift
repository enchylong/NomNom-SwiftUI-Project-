//
//  HeaderDetailView.swift
//  NomNom
//
//  Created by Enchy Long on 2026-06-23.
//

import SwiftUI

struct HeaderDetailView: View {
    var product: Product
    
    //mark: - property
    
    //mark: - body
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6, content: {
            Text("Protective Gear")
            
            Text(product.name)
                .font(.largeTitle)
                .fontWeight(.bold)
        })
        .foregroundColor(.white)
    }
}

#Preview {
    HeaderDetailView(product: productList[0])
        .previewLayout(.sizeThatFits)
        .padding()
        .background(Color.gray)
}
