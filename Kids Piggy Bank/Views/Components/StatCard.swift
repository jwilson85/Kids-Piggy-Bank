//
//  StatCard.swift
//  Kids Piggy Bank
//

import SwiftUI

enum StatCardType {
    case added
    case spent
    case netChange
    
    var iconSystemName: String {
        switch self {
        case .added: return "arrow.up.right"
        case .spent: return "arrow.down.right"
        case .netChange: return "chart.line.uptrend.xyaxis"
        }
    }
    
    var title: String {
        switch self {
        case .added: return "Added"
        case .spent: return "Spent"
        case .netChange: return "Net Change"
        }
    }
    
    var iconBackground: Color {
        switch self {
        case .added: return AppColors.successGreen
        case .spent: return AppColors.dangerRed
        case .netChange: return .clear
        }
    }
    
    var textColor: Color {
        switch self {
        case .added: return Color(hex: "008236")
        case .spent: return Color(hex: "C10007")
        case .netChange: return .white
        }
    }
    
    var labelColor: Color {
        switch self {
        case .added: return Color(hex: "016630")
        case .spent: return Color(hex: "9F0712")
        case .netChange: return .white.opacity(0.9)
        }
    }
    
    var backgroundGradient: LinearGradient {
        switch self {
        case .added:
            return LinearGradient(
                colors: [Color(hex: "DCFCE7"), Color(hex: "B9F8CF")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .spent:
            return LinearGradient(
                colors: [Color(hex: "FFE2E2"), Color(hex: "FFC9C9")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .netChange:
            return AppColors.successGradient
        }
    }
    
    var borderColor: Color {
        switch self {
        case .added: return AppColors.successGreenBorder
        case .spent: return AppColors.dangerRedBorder
        case .netChange: return AppColors.successGreenBorder
        }
    }
}

struct StatCard: View {
    let type: StatCardType
    let amount: Double
    var isCompact: Bool = true
    
    private var formattedAmount: String {
        let prefix = type == .spent ? "-" : "+"
        return "\(prefix)$\(String(format: "%.2f", abs(amount)))"
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Icon
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(type.iconBackground)
                    .frame(width: 40, height: 40)
                    .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
                
                Image(systemName: type.iconSystemName)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
            }
            .opacity(type == .netChange ? 0 : 1)
            .overlay {
                if type == .netChange {
                    Text("📈")
                        .font(.system(size: 20))
                }
            }
            
            // Label
            Text(type.title)
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(type.labelColor)
            
            // Amount
            Text(formattedAmount)
                .font(.system(size: isCompact ? 30 : 48, weight: .black))
                .foregroundColor(type.textColor)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(type.backgroundGradient)
        .clipShape(RoundedRectangle(cornerRadius: isCompact ? 16 : 24))
        .overlay(
            RoundedRectangle(cornerRadius: isCompact ? 16 : 24)
                .stroke(type.borderColor, lineWidth: 3)
        )
        .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)
    }
}

struct NetChangeCard: View {
    let amount: Double
    
    private var formattedAmount: String {
        let prefix = amount >= 0 ? "+" : ""
        return "\(prefix)$\(String(format: "%.2f", amount))"
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            // Header
            HStack(spacing: 8) {
                Text("📈")
                    .font(.system(size: 20))
                Text("Net Change")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white.opacity(0.9))
            }
            
            // Amount
            Text(formattedAmount)
                .font(.system(size: 48, weight: .black))
                .foregroundColor(.white)
                .shadow(color: .black.opacity(0.1), radius: 9, x: 0, y: 7)
            
            // Encouragement
            Text(amount >= 0 ? "🎉 Great saving!" : "💪 Keep it up!")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.white.opacity(0.8))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(24)
        .background(AppColors.successGradient)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(AppColors.successGreenBorder, lineWidth: 3)
        )
        .shadow(color: .black.opacity(0.15), radius: 25, x: 0, y: 12)
    }
}

#Preview {
    ZStack {
        AppColors.backgroundGradient
            .ignoresSafeArea()
        
        VStack(spacing: 16) {
            HStack(spacing: 16) {
                StatCard(type: .added, amount: 15.00)
                StatCard(type: .spent, amount: 10.00)
            }
            
            NetChangeCard(amount: 5.00)
        }
        .padding()
    }
}
