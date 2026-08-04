//
//  NomNomApp.swift
//  NomNom
//
//  Created by Enchy Long on 2026-05-05.
//

import SwiftUI
import Firebase

@main
struct NomNomApp: App {
    var body: some Scene {
        WindowGroup {
            DetailProduct(product: productList[0])
        }
    }
} 
