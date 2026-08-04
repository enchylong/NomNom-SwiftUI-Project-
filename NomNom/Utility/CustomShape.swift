//
//  CustomShape.swift
//  NomNom
//
//  Created by Enchy Long on 2026-06-30.
//

import SwiftUI

struct CustomShape: Shape {
    func path (in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: [.topLeft, .topRight], cornerRadii: CGSize(width: 35, height: 35))
        return Path(path.cgPath)
    }
}

#Preview {
    CustomShape()
}
