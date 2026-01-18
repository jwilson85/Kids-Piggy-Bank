//
//  PiggyBankViewModel.swift
//  Kids Piggy Bank
//

import Foundation
import SwiftUI
import Observation

@Observable
class PiggyBankViewModel {
    var kids: [Kid] = Kid.sampleKids
    var chores: [Chore] = Chore.sampleChores
    
    var totalFamilySavings: Double {
        kids.reduce(0) { $0 + $1.balance }
    }
    
    var formattedTotalSavings: String {
        "$\(String(format: "%.2f", totalFamilySavings))"
    }
    
    // MARK: - Kid Operations
    
    func addKid(name: String, emoji: String) {
        let colors = KidBackgroundColor.allCases
        let color = colors[kids.count % colors.count]
        let newKid = Kid(name: name, emoji: emoji, balance: 0, backgroundColor: color)
        kids.append(newKid)
    }
    
    func deleteKid(at offsets: IndexSet) {
        kids.remove(atOffsets: offsets)
    }
    
    // MARK: - Transaction Operations
    
    func addMoney(to kidId: UUID, amount: Double, title: String) {
        guard let index = kids.firstIndex(where: { $0.id == kidId }) else { return }
        let transaction = Transaction(title: title, amount: amount, type: .earning)
        kids[index].transactions.insert(transaction, at: 0)
        kids[index].balance += amount
    }
    
    func takeMoney(from kidId: UUID, amount: Double, title: String) {
        guard let index = kids.firstIndex(where: { $0.id == kidId }) else { return }
        let transaction = Transaction(title: title, amount: -amount, type: .spending)
        kids[index].transactions.insert(transaction, at: 0)
        kids[index].balance -= amount
    }
    
    // MARK: - Chore Operations
    
    func addChore(name: String, dollarValue: Double) {
        let newChore = Chore(name: name, dollarValue: dollarValue)
        chores.append(newChore)
    }
    
    func updateChore(_ chore: Chore) {
        guard let index = chores.firstIndex(where: { $0.id == chore.id }) else { return }
        chores[index] = chore
    }
    
    func deleteChore(at offsets: IndexSet) {
        chores.remove(atOffsets: offsets)
    }
    
    func deleteChore(_ chore: Chore) {
        chores.removeAll { $0.id == chore.id }
    }
    
    // MARK: - Helper Methods
    
    func getKid(by id: UUID) -> Kid? {
        kids.first { $0.id == id }
    }
    
    func getWeeklyTransactions(for kid: Kid) -> [Transaction] {
        let weekAgo = Calendar.current.date(byAdding: .day, value: -7, to: Date())!
        return kid.transactions.filter { $0.date >= weekAgo }
    }
    
    func getMonthlyTransactions(for kid: Kid) -> [Transaction] {
        let monthAgo = Calendar.current.date(byAdding: .month, value: -1, to: Date())!
        return kid.transactions.filter { $0.date >= monthAgo }
    }
}
