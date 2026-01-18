//
//  Transaction.swift
//  Kids Piggy Bank
//

import Foundation

enum TransactionType: String, Codable {
    case earning
    case spending
}

struct Transaction: Identifiable, Codable {
    let id: UUID
    var title: String
    var amount: Double // positive = earning, negative = spending
    var date: Date
    var type: TransactionType
    
    init(id: UUID = UUID(), title: String, amount: Double, date: Date = Date(), type: TransactionType) {
        self.id = id
        self.title = title
        self.amount = amount
        self.date = date
        self.type = type
    }
    
    var isEarning: Bool {
        type == .earning
    }
    
    var formattedAmount: String {
        let prefix = isEarning ? "+" : "-"
        return "\(prefix)$\(String(format: "%.2f", abs(amount)))"
    }
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d, yyyy"
        return "📅 \(formatter.string(from: date))"
    }
}

// Sample transactions
extension Transaction {
    static let sampleTransactions: [Transaction] = [
        Transaction(title: "Clean Room", amount: 5.00, date: Calendar.current.date(byAdding: .day, value: -1, to: Date())!, type: .earning),
        Transaction(title: "Make Bed", amount: 2.00, date: Calendar.current.date(byAdding: .day, value: -2, to: Date())!, type: .earning),
        Transaction(title: "Bought toy", amount: -10.00, date: Calendar.current.date(byAdding: .day, value: -3, to: Date())!, type: .spending)
    ]
}
