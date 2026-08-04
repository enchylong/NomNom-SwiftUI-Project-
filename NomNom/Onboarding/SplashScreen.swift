//
//  SplashScreen.swift
//  NomNom
//
//  Created by Enchy Long on 2026-05-05.
//

import SwiftUI

struct SplashScreen: View {
    @State private var pulse: CGFloat = 1.0
    @State private var path = NavigationPath()
    var body: some View {
    NavigationStack(path: $path){
        ZStack {
            LinearGradient(
                colors: [
                    Color(hex: "FAA4B5"),
                    Color(hex: "FDDDE3"),
                    Color.white,
                    Color.white,
                    Color.white
                ],
                startPoint: .top,
                endPoint: .bottom)
            .edgesIgnoringSafeArea(.all)
            //first card
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(hex: "FAA4B5"),
                                Color(hex: "FDDDE3"),
                                Color.white
                            ],
                            startPoint: .top,
                            endPoint: .bottom)
                    )
                    .shadow(color: Color.gray.opacity(0.1), radius: 15, x: 0, y: 5)
                    .frame(width: 250, height: 280)
                    .padding(.bottom, 300)
                    .padding(.trailing, 50)
                
            }
            .rotationEffect(.degrees(4))
            //arrow 1
            Image("arrow")
                .resizable()
                .scaledToFit()
                .frame(width: 150, height: 150)
                .foregroundColor(Color(hex: "FAA4B5"))
                .scaleEffect(x: 1, y: -1)
                .offset(x: 110, y: -170)
                .rotationEffect(.degrees(-10))
            
            Button(action: {}) {
                ZStack{
                    Circle()
                        .fill(Color(hex: "FAA4B5").opacity(0.3))
                        .frame(width: 56, height: 56)
                        .scaleEffect(pulse, anchor: .center)
                        .zIndex(0)
                    
                    Image(systemName: "cart.fill")
                        .font(.title2)
                        .foregroundColor(.black)
                        .frame(width: 50, height: 50)
                        .background(Color(hex: "FAA4B5"))
                        .clipShape(Capsule())
                        .scaleEffect(pulse, anchor: .center)
                        .zIndex(1)
                    
                }
                
            }
            .padding(.leading, 300)
            .padding(.bottom, 240)
            .animation(.easeInOut(duration: 0.7), value: pulse)
            .onAppear {
                withAnimation(.easeInOut(duration: 0.7)){
                    pulse = 1.3
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.7)
                {
                    withAnimation(.easeInOut(duration: 0.7)){
                        pulse = 1.0
                    }
                }
            }
            //second card
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(hex: "FFF183"),
                                Color(hex: "FFFACD"),
                                //                                Color.white
                            ],
                            startPoint: .top,
                            endPoint: .bottom)
                    )
                    .shadow(color: Color.gray.opacity(0.1), radius: 15, x: 0, y: 5)
                    .frame(width: 250, height: 280)
                    .padding(.top, 210)
                    .padding(.leading, 30)
                    .padding(.leading, 5)
            }
            .rotationEffect(.degrees(13))
            
            //arrow 2
            Image("arrow")
                .resizable()
                .scaledToFit()
                .frame(width: 150, height: 150)
                .foregroundColor(.yellow)
                .scaleEffect(x: -1, y: 1)
                .offset(x: -120, y: 150)
                .rotationEffect(.degrees(-10))
            Button(action: {}) {
                ZStack{
                    Circle()
                        .fill(Color.yellow.opacity(0.3))
                        .frame(width: 56, height: 56)
                        .scaleEffect(pulse, anchor: .center)
                        .zIndex(0)
                    
                    Image(systemName: "cart.fill")
                        .font(.title2)
                        .foregroundColor(.black)
                        .frame(width: 50, height: 50)
                        .background(Color.yellow)
                        .clipShape(Capsule())
                        .scaleEffect(pulse, anchor: .center)
                        .zIndex(1)
                    
                }
                
            }
            .padding(.leading, -190)
            .padding(.top, 210)
            .animation(.easeInOut(duration: 0.7), value: pulse)
            .onAppear {
                withAnimation(.easeInOut(duration: 0.7)){
                    pulse = 1.3
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.7)
                {
                    withAnimation(.easeInOut(duration: 0.7)){
                        pulse = 1.0
                    }
                }
            }
            
            //yellow chip
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(hex: "FFF183"),
                                Color(hex: "FFF183"),
                                //                                Color.white
                            ],
                            startPoint: .top,
                            endPoint: .bottom)
                    )
                    .shadow(color: Color.gray.opacity(0.1), radius: 15, x: 0, y: 5)
                    .frame(width: 250, height: 280)
                
                ZStack{
                    Image("yellow-chip")
                        .resizable()
                        .scaledToFit()
                        .padding(.trailing, -70)
                        .offset(x: 10, y: 20)
                        .rotationEffect(Angle(degrees: 30))
                    
                    HStack(alignment: .top){
                        VStack(alignment: .leading, content: {
                            Text("Smart Sweets")
                                .font(.system(size: 22, weight: .bold))
                            
                            Text("Gummy")
                                .font(.system(size: 14))
                                .padding(10)
                                .background(.white.opacity(0.7))
                                .clipShape(Capsule())
                        }
                        )
                        Spacer()
                        
                        Image(systemName: "heart.fill")
                            .frame(width: 35, height: 35)
                            .background(.gray.opacity(0.1))
                            .clipShape(Capsule())
                    }
                    .frame(width: 210, height: 100)
                    .offset(x: 0, y: -50)
                }
                
                .frame(width: 230, height: 210)
                .background(.yellow.opacity(0.3))
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .padding(.bottom, 50)
                
                //bottom
                HStack{
                    VStack(alignment: .leading, content: {
                        Text("Price")
                            .font(.system(size: 10))
                        Text("$1.80 USD")
                            .font(.system(size: 14, weight: .bold))
                    })
                    
                    
                    Spacer()
                    
                    Button{
                        
                    }label: {
                        Text("Add To Cart")
                            .font(.system(size: 13))
                            .frame(width: 110, height: 40)
                            .background(Color.black)
                            .clipShape(Capsule())
                            .foregroundColor(Color.white)
                    }
                }
                .frame(width: 230, height: 210)
                .padding(.top, 220)
                
            }
            .rotationEffect(.degrees(13))
            .padding(.top, 150)
            .padding(.leading, 70)
            
            //pink chip
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(hex: "FDDDE3"),
                                Color(hex: "FDDDE3")
                            ],
                            startPoint: .top,
                            endPoint: .bottom)
                    )
                    .shadow(color: Color.gray.opacity(0.1), radius: 15, x: 0, y: 5)
                    .frame(width: 250, height: 280)
                
                ZStack{
                    Image("pink-chip")
                        .resizable()
                        .scaledToFit()
                        .padding(.trailing, -70)
                        .offset(x: 10, y: 20)
                        .frame(width: 250, height: 250)
                        .rotationEffect(Angle(degrees: 30))
                    
                    HStack(alignment: .top){
                        VStack(alignment: .leading, content: {
                            Text("Smart Sweets")
                                .font(.system(size: 22, weight: .bold))
                            
                            Text("Gummy")
                                .font(.system(size: 14))
                                .padding(10)
                                .background(.white.opacity(0.7))
                                .clipShape(Capsule())
                        }
                        )
                        Spacer()
                        
                        Image(systemName: "heart.fill")
                            .frame(width: 35, height: 35)
                            .background(.gray.opacity(0.1))
                            .clipShape(Capsule())
                    }
                    .frame(width: 210, height: 100)
                    .offset(x: 0, y: -50)
                }
                
                .frame(width: 230, height: 210)
                .background(Color(hex: "FAA4B5"))
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .padding(.bottom, 50)
                
                //              bottom
                HStack{
                    VStack(alignment: .leading, content: {
                        Text("Price")
                            .font(.system(size: 10))
                        Text("$1.80 USD")
                            .font(.system(size: 14, weight: .bold))
                    })
                    
                    
                    Spacer()
                    
                    Button{
                        
                    }label: {
                        Text("Add To Cart")
                            .font(.system(size: 13))
                            .frame(width: 110, height: 40)
                            .background(Color.black)
                            .clipShape(Capsule())
                            .foregroundColor(Color.white)
                    }
                }
                .frame(width: 230, height: 210)
                .padding(.top, 220)
                
            }
            .rotationEffect(.degrees(-13))
            .padding(.top, -220)
            .padding(.trailing, 80)
            
        }
        
        VStack(alignment: .leading, content: {
            Text("Your Favorite")
                .font(.system(size: 40, weight: .bold))
            HStack{
                Text("Treat,")
                    .font(.system(size: 40, weight: .bold))
                Text("Anytime")
                    .font(.system(size: 40))
            }
            Text("Sneak delivered fast, fresh, anytime.")
                .font(.system(size: 14))
            
            Spacer()
            
                Button{
                    path.append("next")
                }label: {
                    Text("Get Started")
                        .font(.system(size: 15, weight: .semibold))
                        .frame(maxWidth: .infinity, minHeight: 50)
                        .background(Color.black)
                        .clipShape(Capsule())
                        .foregroundColor(Color.white)
                }
            
                .navigationDestination(for: String.self) { value in
                    if value == "next" {
                        LoginView(onSuccessLogin: {
                            path.append("home")
                        })
                    } else if value == "home" {
                        Entry()
                    }
                }
        })
        .padding(.horizontal, 30)
    }

    }
}

#Preview {
    SplashScreen()
}
