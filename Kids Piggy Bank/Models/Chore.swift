//
//  Chore.swift
//  Kids Piggy Bank
//

import Foundation

struct Chore: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var dollarValue: Double
    
    init(id: UUID = UUID(), name: String, dollarValue: Double) {
        self.id = id
        self.name = name
        self.dollarValue = dollarValue
    }
}

// Sample chores
extension Chore {
    static let sampleChores: [Chore] = [
        Chore(name: "Make Bed", dollarValue: 2.00),
        Chore(name: "Clean Room", dollarValue: 5.00),
        Chore(name: "Do Dishes", dollarValue: 3.00),
        Chore(name: "Take Out Trash", dollarValue: 2.50),
        Chore(name: "Homework Completed", dollarValue: 4.00)
    ]
}
