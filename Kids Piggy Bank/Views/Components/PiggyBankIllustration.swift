//
//  PiggyBankIllustration.swift
//  Kids Piggy Bank
//

import SwiftUI

struct PiggyBankIllustration: View {
    var fillPercentage: Int = 48
    var size: CGFloat = 200
    
    // Animated fill for smooth transitions
    @State private var animatedFill: CGFloat = 0
    
    private var fillColor: LinearGradient {
        LinearGradient(
            colors: [
                Color(hex: "FDC700"),  // Gold
                Color(hex: "F59E0B"),  // Amber
                Color(hex: "D97706")   // Orange
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }
    
    var body: some View {
        ZStack {
            // Base piggy bank (gray/empty state)
            Image("PiggyBank")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: size, height: size * 0.8)
                .saturation(0.3)
                .opacity(0.5)
            
            // Filled portion using mask
            Image("PiggyBankMask")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: size, height: size * 0.8)
                .foregroundStyle(fillColor)
                .mask(
                    GeometryReader { geo in
                        VStack(spacing: 0) {
                            // Empty space at top
                            Color.clear
                                .frame(height: geo.size.height * (1 - animatedFill / 100))
                            
                            // Filled area from bottom
                            Rectangle()
                                .frame(height: geo.size.height * (animatedFill / 100))
                        }
                    }
                )
                .overlay(
                    // Coin pattern overlay
                    Image("PiggyBankMask")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: size, height: size * 0.8)
                        .foregroundStyle(.white.opacity(0.15))
                        .mask(
                            GeometryReader { geo in
                                VStack(spacing: 0) {
                                    Color.clear
                                        .frame(height: geo.size.height * (1 - animatedFill / 100))
                                    
                                    // Coin circles pattern
                                    Canvas { context, canvasSize in
                                        let coinSize: CGFloat = 12
                                        let spacing: CGFloat = 18
                                        
                                        for row in 0..<Int(canvasSize.height / spacing) + 1 {
                                            let offset: CGFloat = row % 2 == 0 ? 0 : spacing / 2
                                            for col in 0..<Int(canvasSize.width / spacing) + 2 {
                                                let x = CGFloat(col) * spacing + offset
                                                let y = CGFloat(row) * spacing
                                                
                                                let rect = CGRect(
                                                    x: x - coinSize / 2,
                                                    y: y - coinSize / 2,
                                                    width: coinSize,
                                                    height: coinSize
                                                )
                                                context.fill(Circle().path(in: rect), with: .color(.white))
                                            }
                                        }
                                    }
                                    .frame(height: geo.size.height * (animatedFill / 100))
                                }
                            }
                        )
                )
            
            // Full color piggy on top (outline/details)
            Image("PiggyBank")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: size, height: size * 0.8)
                .blendMode(.multiply)
                .opacity(0.6)
            
            // Sparkle effects when fill is high
            if animatedFill > 20 {
                sparkleEffects
            }
        }
        .overlay(alignment: .bottomTrailing) {
            // Fill percentage badge
            HStack(spacing: 4) {
                Image(systemName: "chart.bar.fill")
                    .font(.system(size: 10, weight: .bold))
                Text("\(fillPercentage)% Full")
                    .font(.system(size: 12, weight: .bold))
            }
            .foregroundColor(Color(hex: "E60076"))
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Color.white.opacity(0.95))
            .clipShape(Capsule())
            .overlay(
                Capsule()
                    .stroke(AppColors.cardBorder, lineWidth: 1)
            )
            .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
            .offset(x: 10, y: 10)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.0)) {
                animatedFill = CGFloat(fillPercentage)
            }
        }
        .onChange(of: fillPercentage) { _, newValue in
            withAnimation(.easeOut(duration: 0.5)) {
                animatedFill = CGFloat(newValue)
            }
        }
    }
    
    private var sparkleEffects: some View {
        ZStack {
            // Top right sparkle
            Text("✨")
                .font(.system(size: size * 0.12))
                .offset(x: size * 0.35, y: -size * 0.25)
                .opacity(animatedFill > 50 ? 1 : 0.5)
            
            // Left sparkle
            Text("⭐")
                .font(.system(size: size * 0.08))
                .offset(x: -size * 0.4, y: size * 0.1)
                .opacity(animatedFill > 30 ? 0.8 : 0.3)
            
            // Bottom sparkle
            if animatedFill > 70 {
                Text("💫")
                    .font(.system(size: size * 0.1))
                    .offset(x: size * 0.3, y: size * 0.2)
            }
        }
    }
}

struct PiggyBankCard: View {
    var fillPercentage: Int = 48
    
    var body: some View {
        ZStack {
            // Decorative sparkles
            VStack {
                HStack {
                    Spacer()
                    Text("✨")
                        .font(.system(size: 30))
                        .opacity(0.9)
                }
                Spacer()
            }
            .padding(.trailing, -20)
            .padding(.top, -10)
            
            VStack {
                Spacer()
                HStack {
                    Text("⭐")
                        .font(.system(size: 24))
                        .opacity(0.6)
                    Spacer()
                }
            }
            .padding(.leading, -10)
            .padding(.bottom, -5)
            
            // Main piggy bank
            PiggyBankIllustration(fillPercentage: fillPercentage, size: 180)
                .padding(.vertical, 20)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(Color.white.opacity(0.6))
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(AppColors.cardBorder, lineWidth: 3)
        )
        .shadow(color: .black.opacity(0.15), radius: 25, x: 0, y: 12)
    }
}

#Preview {
    ZStack {
        AppColors.backgroundGradient
            .ignoresSafeArea()
        
        VStack(spacing: 30) {
            PiggyBankIllustration(fillPercentage: 25, size: 150)
            PiggyBankIllustration(fillPercentage: 65, size: 150)
            PiggyBankCard(fillPercentage: 48)
                .padding()
        }
    }
}
