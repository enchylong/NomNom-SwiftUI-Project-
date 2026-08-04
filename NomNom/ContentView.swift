//
//  ContentView.swift
//  NomNom
//
//  Created by Enchy Long on 2026-05-05.
//

import SwiftUI

struct ContentView: View {
    @State private var showSplash: Bool = true

    var body: some View {
        ZStack {
            SplashScreen()
            }
        .onAppear {
            DispatchQueue.main
                .asyncAfter(deadline: .now() + 2)
            {
            withAnimation {
                    self.showSplash = false
                }
            }
        }
        }
    }

#Preview {
    ContentView()
}
