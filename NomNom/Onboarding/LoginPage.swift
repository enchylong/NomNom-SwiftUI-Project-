import SwiftUI
import FirebaseAuth

struct LoginView: View {
    @Environment(\.dismiss) private var dismiss
    
    var onSuccessLogin: () -> () = { }
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var createAccount: Bool = false
    @State private var forgetPassword: Bool = false
    @State private var userNotVerified: Bool = false
    @State private var isPerforming: Bool = false
    @State private var alert: AlertModal = .init(message: "")
    @FocusState private var isFocused: Bool
    
    private let brandPink = Color(hex: "FAA4B5")
    private let brandCoral = Color(hex: "FF6B6B")
    private let cardBackgroundBase = Color(hex: "FDDDE3")
    
    private var cardShape: UnevenRoundedRectangle {
        UnevenRoundedRectangle(topLeadingRadius: 30, topTrailingRadius: 30, style: .continuous)
    }
    
    var body: some View {
        ZStack {
            // LAYER 1: Background & Login Form
            VStack(spacing: -30) {
                GeometryReader { geo in
                    Image("loginbg")
                        .resizable()
                        .scaledToFill()
                        .frame(width: geo.size.width, height: geo.size.height, alignment: .top)
                        .overlay(
                            LinearGradient(
                                gradient: Gradient(colors: [Color.clear, Color.clear.opacity(0.5), cardBackgroundBase.opacity(0.95)]),
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                }
                .containerRelativeFrame(.vertical) { length, axis in length * 0.55 }
                .clipped()
                .zIndex(0)
                
                VStack(alignment: .leading, spacing: 12) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Welcome Back")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundStyle(.black)
                            .padding(.bottom, 2)
                        
                        Text("Sign in to continue")
                            .font(.callout)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.top, 5)
                    
                    IconTextField(hint: "Email Address", symbol: "envelope", value: $email)
                        .padding(.top, 10)
                    
                    IconTextField(hint: "Password", symbol: "lock", isPassword: true, value: $password)
                    
                    Button("Forgot Password?") { forgetPassword.toggle() }
                        .padding(.top, 4)
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundStyle(.secondary)
                    
                    TaskButtonView(title: "Sign In") {
                        isFocused = false
                        await login()
                    } onStatusChange: { isLoading in
                        isPerforming = isLoading
                    }
                    .disabled(!isSignInButtonEnabled)
                    .padding(.top, 15)
                    
                    HStack(spacing: 4) {
                        Text("Don't have an account?")
                            .foregroundStyle(.secondary)
                        
                        Button("Sign Up Here") {
                            withAnimation(.spring(response: 0.55, dampingFraction: 0.82)) {
                                createAccount.toggle()
                            }
                        }
                        .underline()
                        .foregroundStyle(Color(hex: "F35695"))
                    }
                    .font(.callout)
                    .fontWeight(.medium)
                    .frame(maxWidth: .infinity)
                    
                    Spacer(minLength: 0)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                .padding([.horizontal, .top], 20)
                .background(
                    cardShape
                        .fill(Color.white)
                        .overlay(alignment: .topTrailing) {
                            Button { dismiss() } label: {
                                Image(systemName: "arrow.left")
                                    .font(.system(size: 18, weight: .bold))
                                    .foregroundStyle(Color(hex: "DDE255"))
                                    .frame(width: 54, height: 54)
                                    .background(Color(hex: "000000"))
                                    .clipShape(Circle())
                                    .shadow(color: Color.black.opacity(0.18), radius: 8, x: 0, y: 4)
                            }
                            .padding(.trailing, 16)
                            .offset(y: -27)
                        }
                )
                .allowsHitTesting(!isPerforming)
                .opacity(isPerforming ? 0.7 : 1)
                .zIndex(1)
            }
            
            // LAYER 2: Sign Up Overlay
            if createAccount {
                SignUpView(isPresented: $createAccount, onSuccessLogin: onSuccessLogin)
                    .zIndex(2)
                    .transition(.asymmetric(insertion: .opacity, removal: .opacity))
            }
        }
        .sheet(isPresented: $forgetPassword) {
            ForgetPasswordView()
                .presentationDetents([.height(230)])
                .presentationBackground(.background)
        }
        .sheetAlert(isPresented: $userNotVerified, prominentSymbol: "envelope.badge", title: "Email Verification", message: "Verification text...", buttonTitle: "Verified?", buttonAction: {})
        .customeAlert($alert)
        .focused($isFocused)
        .ignoresSafeArea(.keyboard, edges: .bottom)
        .navigationBarHidden(true)
        .ignoresSafeArea(edges: .top)
    }
    
    private func login() async {
        isPerforming = true
        defer { isPerforming = false }
        do {
            let auth = Auth.auth()
            let result = try await auth.signIn(withEmail: email, password: password)
            print("🔵 Logged in: \(result.user.email ?? "")")
            print("🔵 Email verified: \(result.user.isEmailVerified)")
            if result.user.isEmailVerified {
                onSuccessLogin()
            } else {
                try await result.user.sendEmailVerification()
                userNotVerified = true
            }
        } catch {
            print("❌ Login error: \(error.localizedDescription)")
            alert.message = error.localizedDescription
            alert.show = true
        }
    }
    var isSignInButtonEnabled: Bool {
        !email.isEmpty && !password.isEmpty
    }
}
