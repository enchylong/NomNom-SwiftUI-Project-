//
//  LoginPage.swift
//  NomNom
//
//  Created by Enchy Long on 2026-05-11.
//

import SwiftUI
import FirebaseAuth

struct LoginPage<Content: View>: View {
    init(appStorageID: String, @ViewBuilder content: @escaping () -> Content){
        self._isLoggedIn = AppStorage(wrappedValue: false, appStorageID)
//        After logged content
        self.content = content()
    }
    
    private var content: Content
    @AppStorage("isLoggedIn") private var isLoggedIn: Bool = false
    
    var body: some View{
        ZStack {
            if isLoggedIn {
                content
            }else{
//                Login / register view
                LoginView{
//                add to next page here
                    isLoggedIn = true
                }
            }
        }
        .task {
            if let user = Auth.auth().currentUser, !user.isEmailVerified {
                try? Auth.auth().signOut()
            }
        }
    }
}

#Preview {
    ContentView()
}
