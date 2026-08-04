//
//  IconTextField.swift
//  NomNom
//
//  Created by Enchy Long on 2026-05-26.
//

import SwiftUI

struct IconTextField: View {
    var hint: String
    var symbol: String
    var isPassword: Bool = false
    @Binding var value: String
    
    private let brandTextAndIconColor = Color(hex: "F35695")
    private let brandBackgroundColor = Color(hex: "F8DBDB")
    
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: symbol)
                .font(.callout)
                .foregroundStyle(brandTextAndIconColor.opacity(0.7)) // Slightly softened icon
                .frame(width: 30)
            
            Group {
                if isPassword {
                    SecureField(text: $value) {
                        Text(hint)
                            .foregroundStyle(brandTextAndIconColor.opacity(0.4)) // Muted placeholder hint
                    }
                    .textContentType(.oneTimeCode)
                } else {
                    TextField(text: $value) {
                        Text(hint)
                            .foregroundStyle(brandTextAndIconColor.opacity(0.4))
                    }
                }
            }
            .foregroundStyle(brandTextAndIconColor)
        }
        .padding(.horizontal, 15)
        .padding(.vertical, 12)
        .background(
            // FIX: Drastically lowered opacity so the input fields look clean and subtle
            brandBackgroundColor.opacity(0.30)
        )
        .clipShape(.capsule)
    }
}
