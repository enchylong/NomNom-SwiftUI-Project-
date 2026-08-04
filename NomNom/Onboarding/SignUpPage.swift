import SwiftUI
import FirebaseAuth

struct SignUpView: View {
    @Binding var isPresented: Bool
    var onSuccessLogin: () -> () = { }

    @State private var bottomOffset: CGFloat = 1000
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var userNotVerified: Bool = false

    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.black.opacity(0.3)
                    .ignoresSafeArea()
                    .onTapGesture { close() }

                VStack(spacing: 0) {
                    Image("signupbg3")
                        .resizable()
                        .scaledToFill()
                        .frame(width: geo.size.width, height: geo.size.height, alignment: .top)
                        .clipped()
                        .overlay(
                            LinearGradient(
                                gradient: Gradient(stops: [
                                    .init(color: .clear, location: 0.0),
                                    .init(color: .clear, location: 0.25),
                                    .init(color: Color(hex: "E87AA0").opacity(0.6), location: 0.45),
                                    .init(color: Color(hex: "E87AA0").opacity(0.9), location: 0.58),
                                    .init(color: Color(hex: "C9547A"), location: 0.65),
                                    .init(color: Color(hex: "C9547A"), location: 1.0),
                                ]),
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                }
                .ignoresSafeArea()

                // Card — slides in from BOTTOM
                VStack(alignment: .leading, spacing: 0) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Let's get")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundColor(.white)
                        Text("started")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundColor(.white)
                        Text("today")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundColor(.white)
                    }
                    .padding(.top, 36)
                    .padding(.horizontal, 24)
                    .padding(.bottom, 24)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(hex: "E87AA0"))

                    // White form section
                    VStack(alignment: .leading, spacing: 14) {
                        IconTextField(
                            hint: "Email Address",
                            symbol: "envelope",
                            value: $email
                        )
                        IconTextField(
                            hint: "Password",
                            symbol: "lock",
                            isPassword: true,
                            value: $password
                        )
                        IconTextField(
                            hint: "Confirm Password",
                            symbol: "lock",
                            isPassword: true,
                            value: $confirmPassword
                        )

                        TaskButtonView(title: "Create Account") {
                            guard password == confirmPassword else {
                                print("❌ Passwords don't match")
                                return
                            }
                            do {
                                let result = try await Auth.auth().createUser(withEmail: email, password: password)
                                try await result.user.sendEmailVerification()
                                userNotVerified = true
                            } catch {
                                print("❌ Sign up error: \(error.localizedDescription)")
                            }
                        }
                        .padding(.top, 10)
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 24)
                    .padding(.bottom, 16)
                    .background(Color.white)
                }
                .clipShape(RoundedRectangle(cornerRadius: 30))
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 20)
                .offset(y: bottomOffset)
                .zIndex(2)

                // Back button — appears with the card
                Button {
                    close()
                } label: {
                    Image(systemName: "arrow.left")
                        .font(.title3.bold())
                        .foregroundStyle(.white)
                        .frame(width: 54, height: 54)
                        .background(Color(hex: "E87AA0"))
                        .clipShape(Circle())
                        .shadow(radius: 8)
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.trailing, 40)
                .offset(y: bottomOffset - 50)
                .zIndex(3)
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                bottomOffset = 90
            }
        }
        .sheetAlert(
            isPresented: $userNotVerified,
            prominentSymbol: "envelope.badge",
            title: "Email Verification",
            message: "Please verify your email before logging in. Check your inbox!",
            buttonTitle: "OK",
            buttonAction: {
                close()
            }
        )
    }

    func close() {
        withAnimation(.easeOut(duration: 0.3)) {
            bottomOffset = 1000
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            isPresented = false
        }
    }
}
