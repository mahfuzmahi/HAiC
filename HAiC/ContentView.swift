import SwiftUI

struct ContentView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var isPasswordVisible = false
    @State private var showingSignInNotice = false
    @FocusState private var focusedField: Field?

    private enum Field: Hashable {
        case email
        case password
    }

    private let ink = Color(red: 0.12, green: 0.22, blue: 0.20)
    private let green = Color(red: 0.12, green: 0.48, blue: 0.38)
    private let muted = Color(red: 0.40, green: 0.48, blue: 0.45)
    private let canvas = Color(red: 0.97, green: 0.98, blue: 0.96)

    var body: some View {
        ZStack {
            canvas.ignoresSafeArea()

            Circle()
                .fill(Color(red: 0.87, green: 0.94, blue: 0.88))
                .frame(width: 260, height: 260)
                .blur(radius: 2)
                .offset(x: 170, y: -390)
                .accessibilityHidden(true)

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    brand
                        .padding(.bottom, 50)

                    Text("Your health,\nwith a little more insight.")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                        .tracking(-0.7)
                        .lineSpacing(3)
                        .foregroundStyle(ink)
                        .fixedSize(horizontal: false, vertical: true)

                    Text("Sign in to continue to your personal health companion.")
                        .font(.system(size: 16))
                        .foregroundStyle(muted)
                        .lineSpacing(4)
                        .padding(.top, 12)
                        .padding(.bottom, 32)

                    VStack(alignment: .leading, spacing: 20) {
                        VStack(alignment: .leading, spacing: 9) {
                            Text("Email address")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundStyle(ink)

                            TextField("you@example.com", text: $email)
                                .font(.system(size: 16))
                                .keyboardType(.emailAddress)
                                .textContentType(.emailAddress)
                                .textInputAutocapitalization(.never)
                                .autocorrectionDisabled()
                                .submitLabel(.next)
                                .focused($focusedField, equals: .email)
                                .onSubmit { focusedField = .password }
                                .padding(.horizontal, 16)
                                .frame(height: 56)
                                .background(.white, in: RoundedRectangle(cornerRadius: 16))
                                .overlay {
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color.black.opacity(0.08), lineWidth: 1)
                                }
                        }

                        VStack(alignment: .leading, spacing: 9) {
                            Text("Password")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundStyle(ink)

                            HStack(spacing: 12) {
                                Group {
                                    if isPasswordVisible {
                                        TextField("Enter your password", text: $password)
                                    } else {
                                        SecureField("Enter your password", text: $password)
                                    }
                                }
                                .font(.system(size: 16))
                                .textContentType(.password)
                                .textInputAutocapitalization(.never)
                                .focused($focusedField, equals: .password)
                                .submitLabel(.done)
                                .onSubmit(signIn)

                                Button {
                                    isPasswordVisible.toggle()
                                } label: {
                                    Image(systemName: isPasswordVisible ? "eye.slash" : "eye")
                                        .font(.system(size: 16, weight: .medium))
                                        .foregroundStyle(muted)
                                }
                                .accessibilityLabel(isPasswordVisible ? "Hide password" : "Show password")
                            }
                            .padding(.horizontal, 16)
                            .frame(height: 56)
                            .background(.white, in: RoundedRectangle(cornerRadius: 16))
                            .overlay {
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color.black.opacity(0.08), lineWidth: 1)
                            }
                        }
                    }

                    Button(action: signIn) {
                        HStack(spacing: 10) {
                            Text("Sign in")
                                .font(.system(size: 16, weight: .semibold))
                            Image(systemName: "arrow.right")
                                .font(.system(size: 14, weight: .semibold))
                        }
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 58)
                        .background(green, in: RoundedRectangle(cornerRadius: 17))
                    }
                    .padding(.top, 28)
                    .accessibilityHint("Authentication is not connected in this preview.")

                    HStack(spacing: 7) {
                        Image(systemName: "lock.shield")
                            .font(.system(size: 13, weight: .medium))
                        Text("Your health information deserves care.")
                            .font(.system(size: 13, weight: .medium))
                    }
                    .foregroundStyle(muted)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 24)
                }
                .padding(.horizontal, 28)
                .padding(.top, 28)
                .padding(.bottom, 32)
                .frame(maxWidth: 480)
                .frame(maxWidth: .infinity)
            }
        }
        .preferredColorScheme(.light)
        .alert("Sign-in isn’t connected yet", isPresented: $showingSignInNotice) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Connect an authentication provider to enable sign-in.")
        }
    }

    private var brand: some View {
        HStack(spacing: 11) {
            Image(systemName: "heart.text.square.fill")
                .font(.system(size: 22, weight: .medium))
                .foregroundStyle(.white)
                .frame(width: 46, height: 46)
                .background(green, in: RoundedRectangle(cornerRadius: 15))

            Text("HAiC")
                .font(.system(size: 21, weight: .bold, design: .rounded))
                .tracking(0.3)
                .foregroundStyle(ink)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("HAiC, Health AI Companion")
    }

    private func signIn() {
        focusedField = nil
        showingSignInNotice = true
    }
}
