//
//  View+Extension.swift
//  NomNom
//
//  Created by Enchy Long on 2026-05-26.
//

import SwiftUI

extension View {
    var isiOS26: Bool {
        if #available(iOS 26, *) {
            return true
            
        }
        return false
    }
    
    @ViewBuilder
    func sheetAlert(
        isPresented: Binding<Bool>,
        prominentSymbol: String,
        title: String,
        message: String,
        buttonTitle: String,
        buttonAction: @escaping () async -> ()
    ) -> some View {
            self
                .sheet(isPresented: isPresented) {
                    VStack(spacing: 15){
                        Image(systemName: prominentSymbol)
                            .font(.system(size: 100))
        
                        VStack(alignment: .center, spacing: 6){
                            Text(title)
                                .lineLimit(1)
                            
                            Text(message)
                                .font(.caption)
                                .lineLimit(2)
                                .foregroundStyle(.gray)
                                .multilineTextAlignment(.center)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                        
                        TaskButtonView(title: buttonTitle){
                            await buttonAction()
                        }
                    }
                    .padding([.horizontal, .top], 20)
                    .padding(.bottom, isiOS26 ? 20 : 10)
                    .presentationBackground(.background)
                    .presentationDetents([.height(270)])
                    .presentationCornerRadius(isiOS26 ? nil : 30)
                    .ignoresSafeArea(isiOS26 ? .all : [])
                    .interactiveDismissDisabled()
                                        
            }
        }
    
    @ViewBuilder
    func customeAlert(_ modal: Binding<AlertModal>) -> some View {
        self
            .sheetAlert(
                isPresented: modal.show,
                prominentSymbol: modal.wrappedValue.icon,
                title: modal.wrappedValue.title,
                message: modal.wrappedValue.message,
                buttonTitle: "Done") {
                    if let action = modal.wrappedValue.action {
                        action()
                    }
                    modal.wrappedValue.show = false
            }
    }
}

struct AlertModal {
    var show: Bool = false
    var icon: String = "exclamationmark.triangle.fill"
    var title: String = "Something went wrong!"
    var message: String
    var action: (() -> ())? = nil
}


//scrolling text

struct ScrollingTextRow: View {
    let text: String
    let isRightToLeft: Bool
    @State private var offset: CGFloat = 0

    private let itemWidth: CGFloat = 280  // approximate width of one "MUNCH! " unit
    private let repeatCount: Int = 10

    var totalWidth: CGFloat { itemWidth * CGFloat(repeatCount) }

    var body: some View {
        // Two identical sets side by side — when the first scrolls out,
        // the second is already in place, creating a seamless loop
        HStack(spacing: 0) {
            ForEach(0..<2, id: \.self) { _ in
                HStack(spacing: 40) {
                    ForEach(0..<repeatCount, id: \.self) { _ in
                        Text(text)
                            .font(.system(size: 80, weight: .black))
                            .foregroundColor(.white.opacity(0.3))
                            .fixedSize()
                    }
                }
                .frame(width: totalWidth)
            }
        }
        .offset(x: offset)
        .onAppear {
            offset = isRightToLeft ? 0 : -totalWidth
            withAnimation(.linear(duration: 15).repeatForever(autoreverses: false)) {
                offset = isRightToLeft ? -totalWidth : 0
            }
        }
        .frame(height: 100)
        .clipped()
    }
}

