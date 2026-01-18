//
//  Kid.swift
//  Kids Piggy Bank
//

import Foundation
import SwiftUI

struct Kid: Identifiable, Codable, Hashable {
    static func == (lhs: Kid, rhs: Kid) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    let id: UUID
    var name: String
    var emoji: String
    var balance: Double
    var transactions: [Transaction]
    var backgroundColor: KidBackgroundColor
    
    init(id: UUID = UUID(), name: String, emoji: String, balance: Double, transactions: [Transaction] = [], backgroundColor: KidBackgroundColor = .pink) {
        self.id = id
        self.name = name
        self.emoji = emoji
        self.balance = balance
        self.transactions = transactions
        self.backgroundColor = backgroundColor
    }
    
    var formattedBalance: String {
        "$\(String(format: "%.2f", balance))"
    }
    
    // Calculate fill percentage (assume $100 is full)
    var fillPercentage: Int {
        min(100, max(0, Int((balance / 100.0) * 100)))
    }
    
    // Calculate weekly stats
    var weeklyAdded: Double {
        let weekAgo = Calendar.current.date(byAdding: .day, value: -7, to: Date())!
        return transactions
            .filter { $0.date >= weekAgo && $0.type == .earning }
            .reduce(0) { $0 + $1.amount }
    }
    
    var weeklySpent: Double {
        let weekAgo = Calendar.current.date(byAdding: .day, value: -7, to: Date())!
        return transactions
            .filter { $0.date >= weekAgo && $0.type == .spending }
            .reduce(0) { $0 + abs($1.amount) }
    }
    
    var monthlyAdded: Double {
        let monthAgo = Calendar.current.date(byAdding: .month, value: -1, to: Date())!
        return transactions
            .filter { $0.date >= monthAgo && $0.type == .earning }
            .reduce(0) { $0 + $1.amount }
    }
    
    var monthlySpent: Double {
        let monthAgo = Calendar.current.date(byAdding: .month, value: -1, to: Date())!
        return transactions
            .filter { $0.date >= monthAgo && $0.type == .spending }
            .reduce(0) { $0 + abs($1.amount) }
    }
}

enum KidBackgroundColor: String, Codable, CaseIterable {
    case pink
    case yellow
    case purple
    
    var gradient: LinearGradient {
        switch self {
        case .pink:
            return LinearGradient(
                colors: [Color(hex: "FEF9C2"), Color(hex: "FCE7F3")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .yellow:
            return LinearGradient(
                colors: [Color(hex: "FEF9C2"), Color(hex: "FEF3C7")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .purple:
            return LinearGradient(
                colors: [Color(hex: "FCE7F3"), Color(hex: "F3E8FF")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
    }
    
    var borderColor: Color {
        switch self {
        case .pink:
            return Color(hex: "FCCEE8")
        case .yellow:
            return Color(hex: "FDE68A")
        case .purple:
            return Color(hex: "E9D5FF")
        }
    }
}

// Sample kids
extension Kid {
    static let sampleKids: [Kid] = [
        Kid(name: "Emma", emoji: "👧", balance: 47.50, transactions: Transaction.sampleTransactions, backgroundColor: .pink),
        Kid(name: "Liam", emoji: "👦", balance: 23.00, transactions: [], backgroundColor: .yellow),
        Kid(name: "Olivia", emoji: "👧", balance: 65.25, transactions: [], backgroundColor: .purple)
    ]
}

// Color extension for hex colors
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
