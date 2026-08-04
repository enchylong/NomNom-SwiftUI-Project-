//
//  CategoryModal.swift
//  NomNom
//
//  Created by Enchy Long on 2026-05-27.
//

import SwiftUI

struct CategoryModal: Identifiable, Hashable {
    var id: UUID = .init()
    var icon: String
    var title: String
}

var categoryList: [CategoryModal] = [
    CategoryModal(icon: "", title: "All"),
    CategoryModal(icon: "choco", title: "Choco"),
    CategoryModal(icon: "waffle", title: "Waffle"),
    CategoryModal(icon: "toffle", title: "Toffle"),
    ]
