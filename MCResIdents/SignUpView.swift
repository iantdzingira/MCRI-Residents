//
//  SignUpView.swift
//  MCResIdents
//
//  Created by Ian. T. Dzingira on 10/23/25.
//
import SwiftUI

struct SignUpView: View {
    
    @EnvironmentObject var userStore: UserStore
    @Environment(\.dismiss) var dismiss
    
    @State private var username = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var signupError: String? = nil
    @State private var isSigningUp = false
    
  
    private let primaryOrange = Color(red: 1.0, green: 0.34, blue: 0.13)
    private let darkBackground = Color(red: 0.08, green: 0.08, blue: 0.08)
    private let lightGray = Color(white: 0.9)
    private let cardBackground = Color(red: 0.12, green: 0.12, blue: 0.12)
    
    var body: some View {
        NavigationView {
            ZStack {
            
                darkBackground.ignoresSafeArea()
                
                VStack(spacing: 0) {
               
                    VStack(spacing: 16) {
                        Image(systemName: "person.crop.circle.badge.plus")
                            .font(.system(size: 40))
                            .foregroundColor(primaryOrange)
                        
                        VStack(spacing: 8) {
                            Text("Join MCRI Residents")
                                .font(.system(.title2, design: .rounded))
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            
                            Text("Create your account")
                                .font(.system(.subheadline, design: .rounded))
                                .foregroundColor(lightGray.opacity(0.8))
                        }
                    }
                    .padding(.top, 20)
                    .padding(.bottom, 30)
                    
                    VStack(spacing: 20) {
                        CustomTextField(
                            text: $username,
                            placeholder: "Username",
                            systemImage: "person"
                        )
                        
                        CustomTextField(
                            text: $email,
                            placeholder: "Email Address",
                            systemImage: "envelope",
                            keyboardType: .emailAddress
                        )
                        
                        CustomSecureField(
                            text: $password,
                            placeholder: "Password",
                            systemImage: "lock"
                        )
                        
                        CustomSecureField(
                            text: $confirmPassword,
                            placeholder: "Confirm Password",
                            systemImage: "lock.fill"
                        )
                    }
                    .padding(.horizontal, 24)
                    
                    if let error = signupError {
                        HStack {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.red)
                                .font(.caption)
                            
                            Text(error)
                                .foregroundColor(.red)
                                .font(.system(.caption, design: .rounded))
                                .fontWeight(.medium)
                        }
                        .padding(.horizontal, 24)
                        .padding(.top, 16)
                        .transition(.opacity.combined(with: .move(edge: .top)))
                    }
                    
                    Button(action: performSignUp) {
                        ZStack {
                            if isSigningUp {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            } else {
                                HStack(spacing: 12) {
                                    Image(systemName: "person.badge.plus.fill")
                                        .font(.system(size: 18, weight: .medium))
                                    
                                    Text("Create Account")
                                        .font(.system(.headline, design: .rounded))
                                        .fontWeight(.semibold)
                                }
                            }
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(primaryOrange)
                        .cornerRadius(14)
                        .shadow(color: primaryOrange.opacity(0.3), radius: 8, x: 0, y: 4)
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 30)
                    .disabled(isSigningUp)
                    .opacity(isSigningUp ? 0.7 : 1.0)
                    
                    Spacer()
                    
                    VStack(spacing: 8) {
                        Text("By joining, you agree to our")
                            .font(.system(.caption, design: .rounded))
                            .foregroundColor(lightGray.opacity(0.6))
                        
                        HStack(spacing: 4) {
                            Button("Terms of Service") {
                                // Handle terms tap
                            }
                            .font(.system(.caption, design: .rounded))
                            .fontWeight(.medium)
                            .foregroundColor(primaryOrange)
                            
                            Text("and")
                                .font(.system(.caption, design: .rounded))
                                .foregroundColor(lightGray.opacity(0.6))
                            
                            Button("Privacy Policy") {
                                // Handle privacy policy tap
                            }
                            .font(.system(.caption, design: .rounded))
                            .fontWeight(.medium)
                            .foregroundColor(primaryOrange)
                        }
                    }
                    .padding(.bottom, 20)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
        
        .presentationDragIndicator(.visible)
        .interactiveDismissDisabled(isSigningUp)
    }
    
    private func performSignUp() {
        
        guard !username.isEmpty, !email.isEmpty, !password.isEmpty, !confirmPassword.isEmpty else {
            withAnimation(.spring()) {
                signupError = "All fields are required."
            }
            return
        }
        
        guard password == confirmPassword else {
            withAnimation(.spring()) {
                signupError = "Passwords do not match."
            }
            return
        }
        
        guard password.count >= 6 else {
            withAnimation(.spring()) {
                signupError = "Password must be at least 6 characters."
            }
            return
        }
        
        guard email.contains("@") && email.contains(".") else {
            withAnimation(.spring()) {
                signupError = "Please enter a valid email address."
            }
            return
        }
        
        isSigningUp = true
        signupError = nil
     
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            userStore.addUser(username: username, email: email, password: password)
            isSigningUp = false
            dismiss()
        }
    }
}

struct CustomTextField: View {
    @Binding var text: String
    let placeholder: String
    let systemImage: String
    var keyboardType: UIKeyboardType = .default
    
    private let primaryOrange = Color(red: 1.0, green: 0.34, blue: 0.13)
    private let lightGray = Color(white: 0.3)
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: systemImage)
                .foregroundColor(primaryOrange.opacity(0.7))
                .frame(width: 20)
            
            TextField(placeholder, text: $text)
                .foregroundColor(.white)
                .keyboardType(keyboardType)
                .autocapitalization(.none)
                .disableAutocorrection(true)
        }
        .padding(.horizontal, 16)
        .frame(height: 56)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(red: 0.15, green: 0.15, blue: 0.15))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(lightGray.opacity(0.2), lineWidth: 1)
                )
        )
    }
}

struct CustomSecureField: View {
    @Binding var text: String
    let placeholder: String
    let systemImage: String
    
    private let primaryOrange = Color(red: 1.0, green: 0.34, blue: 0.13)
    private let lightGray = Color(white: 0.3)
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: systemImage)
                .foregroundColor(primaryOrange.opacity(0.7))
                .frame(width: 20)
            
            SecureField(placeholder, text: $text)
                .foregroundColor(.white)
                .autocapitalization(.none)
                .disableAutocorrection(true)
        }
        .padding(.horizontal, 16)
        .frame(height: 56)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(red: 0.15, green: 0.15, blue: 0.15))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(lightGray.opacity(0.2), lineWidth: 1)
                )
        )
    }
}

#Preview {
    SignUpView()
        .environmentObject(UserStore())
}
