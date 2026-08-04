//
//  ForgetPwdPage.swift
//  NomNom
//
//  Created by Enchy Long on 2026-05-26.
//

import SwiftUI
import FirebaseAuth

struct ForgetPasswordView: View {
    @State private var email: String = ""
    @State private var isperforming: Bool = false
    @State private var alert: AlertModal = .init(message: "")
    @Environment(\.dismiss) var dismiss
    @FocusState private var isFocused: Bool
    var body: some View {
        VStack(alignment: .leading, spacing: 12){
            VStack(alignment: .leading, spacing: 8){
                Text("Forget Password?")
                    .font(.title)
                
                Text("Enter your email to reset your email.")
                    .textScale(.secondary)
                    .foregroundStyle(.gray)
            }
            .fontWeight(.medium)
            
            IconTextField(hint: "Email Address", symbol: "envelope", value: $email)
                .padding(.top, 10)
            
            TaskButtonView(title: "Send Reset Link"){
                isFocused = false
                await sendPasswordResetLink()
                
                
            } onStatusChange: { isLoading in
                isperforming = isLoading
            }
            .disabled(email.isEmpty)
            .padding(.top, 5)
        }
        .padding(.horizontal, 20)
        .padding(.top, 25)
        .allowsHitTesting(!isperforming)
        .opacity(isperforming ? 0.7 : 1)
        .focused($isFocused)
        .customeAlert($alert)
        // disabling interaction dismiss when keyboard is active /isPerforming action
        .interactiveDismissDisabled(isFocused || isperforming)
    }
    private func sendPasswordResetLink() async {
        do {
            let auth = Auth.auth()
            try await auth .sendPasswordReset(withEmail: email)
            /// success with a greeting!
            alert = .init(
                show: true, icon: "checkmark.circle.fill",
                title: "Email Sent!",
                message: "Check your email for a reset link.",
                action: {
                    dismiss()
                }
            )
        } catch {
            alert.message = error.localizedDescription
            alert.show = true
        }
    }
}
