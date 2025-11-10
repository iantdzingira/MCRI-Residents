//
//  ContentView.swift
//  MCResIdents
//
//  Created by Ian. T. Dzingira on 10/23/25.
//

import SwiftUI
import SwiftData

struct WelcomeView: View {
    @State private var navigationPath = NavigationPath()

    @State private var showingSignUpSheet = false
    
    private let primaryOrange = Color(red: 1.0, green: 0.34, blue: 0.13)
    private let darkBackground = Color(red: 0.08, green: 0.08, blue: 0.08)
    private let lightGray = Color(white: 0.9)

    var body: some View {
        NavigationStack(path: $navigationPath) {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [darkBackground, Color(red: 0.12, green: 0.12, blue: 0.12)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .edgesIgnoringSafeArea(.all)
                
                VStack(spacing: 40) {
                    
                    VStack(spacing: 20) {
                        Image("mcri")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 380, height: 350)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                            .shadow(color: primaryOrange.opacity(0.3), radius: 15, x: 0, y: 8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(primaryOrange.opacity(0.2), lineWidth: 1)
                            )
                        
                        VStack(spacing: 8) {
                            Text("MCRI RESIDENTS")
                                .font(.system(size: 32, weight: .black, design: .rounded))
                                .foregroundColor(.white)
                                .tracking(0.5)
                            
                            Text("Matter Career Readiness Institute")
                                .font(.system(.headline, design: .rounded))
                                .fontWeight(.medium)
                                .foregroundColor(lightGray)
                                .tracking(0.3)
                        }
                    }
                    
                    VStack(spacing: 16) {
                        Divider()
                            .background(primaryOrange.opacity(0.3))
                            .frame(width: 100)
                        
                        Text("“You matter, I matter, everyone matters.”")
                            .font(.system(.title3, design: .serif))
                            .italic()
                            .fontWeight(.light)
                            .foregroundColor(lightGray)
                            .multilineTextAlignment(.center)
                            .lineSpacing(4)
                        
                        Divider()
                            .background(primaryOrange.opacity(0.3))
                            .frame(width: 100)
                    }
                    
                    VStack(spacing: 20) {
                        
                        Button(action: {
                            
                        }) {
                            HStack {
                                Text("Sign In")
                                    .font(.system(.title2, design: .rounded))
                                    .fontWeight(.bold)
                            }
                            .foregroundColor(.white)
                            .frame(width: 320, height: 56)
                            .background(primaryOrange)
                            .cornerRadius(14)
                            .shadow(color: primaryOrange.opacity(0.4), radius: 8, x: 0, y: 4)
                        }
                        .buttonStyle(ScaleButtonStyle())
                        
                        NavigationLink(destination: SignUpView()) {
                            Text("Create Account")
                                .font(.system(.headline, design: .rounded))
                                .fontWeight(.semibold)
                                .foregroundColor(primaryOrange)
                                .frame(width: 320, height: 56)
                                .background(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(primaryOrange, lineWidth: 2.5)
                                )
                        }
                        .contentShape(RoundedRectangle(cornerRadius: 14))
                        .buttonStyle(ScaleButtonStyle())
                    }
                    .padding(.top, 10)
                }
                .padding(32)
            }
            .navigationBarBackButtonHidden(true)
        }
    }
}

struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

#Preview {
    WelcomeView()
        .modelContainer(for: Item.self, inMemory: true)
}
