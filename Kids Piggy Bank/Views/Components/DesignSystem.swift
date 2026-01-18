//
//  DesignSystem.swift
//  Kids Piggy Bank
//

import SwiftUI

// MARK: - App Colors
struct AppColors {
    // Primary Pink Gradient
    static let primaryPinkStart = Color(hex: "F6339A")
    static let primaryPinkMid = Color(hex: "FB64B6")
    static let primaryPinkEnd = Color(hex: "F6339A")
    
    // Background Gradient
    static let backgroundYellow = Color(hex: "FEF9C2")
    static let backgroundPink = Color(hex: "FCE7F3")
    static let backgroundPurple = Color(hex: "F3E8FF")
    
    // Success Green
    static let successGreen = Color(hex: "00C950")
    static let successGreenLight = Color(hex: "05DF72")
    static let successGreenBg = Color(hex: "DCFCE7")
    static let successGreenBorder = Color(hex: "7BF1A8")
    
    // Danger Red
    static let dangerRed = Color(hex: "FB2C36")
    static let dangerRedLight = Color(hex: "FF6467")
    static let dangerRedBg = Color(hex: "FFE2E2")
    static let dangerRedBorder = Color(hex: "FFA2A2")
    
    // Card Colors
    static let cardBorder = Color(hex: "FCCEE8")
    static let cardBackground = Color.white.opacity(0.6)
    
    // Text Colors
    static let textPrimary = Color(hex: "1E2939")
    static let textSecondary = Color(hex: "6A7282")
    static let textDark = Color(hex: "101828")
    
    // Gradients
    static var primaryGradient: LinearGradient {
        LinearGradient(
            colors: [primaryPinkStart, primaryPinkMid, primaryPinkEnd],
            startPoint: .leading,
            endPoint: .trailing
        )
    }
    
    static var backgroundGradient: LinearGradient {
        LinearGradient(
            colors: [backgroundYellow, backgroundPink, backgroundPurple],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    static var savingsCardGradient: LinearGradient {
        LinearGradient(
            colors: [Color(hex: "FDC700"), Color(hex: "FB64B6"), Color(hex: "AD46FF")],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    static var successGradient: LinearGradient {
        LinearGradient(
            colors: [successGreenLight, successGreen],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    static var dangerGradient: LinearGradient {
        LinearGradient(
            colors: [dangerRedLight, dangerRed],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    static var viewSummaryGradient: LinearGradient {
        LinearGradient(
            colors: [Color(hex: "51A2FF"), Color(hex: "AD46FF")],
            startPoint: .leading,
            endPoint: .trailing
        )
    }
}

// MARK: - Card Styles
struct CardStyle: ViewModifier {
    var backgroundColor: Color = .white
    var borderColor: Color = AppColors.cardBorder
    var cornerRadius: CGFloat = 24
    
    func body(content: Content) -> some View {
        content
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(borderColor, lineWidth: 3)
            )
            .shadow(color: .black.opacity(0.1), radius: 15, x: 0, y: 10)
    }
}

extension View {
    func cardStyle(
        backgroundColor: Color = .white,
        borderColor: Color = AppColors.cardBorder,
        cornerRadius: CGFloat = 24
    ) -> some View {
        modifier(CardStyle(backgroundColor: backgroundColor, borderColor: borderColor, cornerRadius: cornerRadius))
    }
}

// MARK: - Button Styles
struct PrimaryButtonStyle: ButtonStyle {
    var gradient: LinearGradient = AppColors.primaryGradient
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.horizontal, 24)
            .padding(.vertical, 16)
            .background(gradient)
            .foregroundColor(.white)
            .font(.system(size: 18, weight: .bold))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(color: .black.opacity(0.15), radius: 10, x: 0, y: 5)
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .animation(.easeInOut(duration: 0.15), value: configuration.isPressed)
    }
}

struct ActionButtonStyle: ButtonStyle {
    var backgroundColor: Color = .white
    var iconBackgroundColor: Color = AppColors.successGreen
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .animation(.easeInOut(duration: 0.15), value: configuration.isPressed)
    }
}

// MARK: - Header Button Style
struct HeaderButtonStyle: View {
    let systemName: String
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
                .frame(width: 48, height: 48)
                .background(Color.white.opacity(0.2))
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
        }
    }
}
