//
//  TransactionRow.swift
//  Kids Piggy Bank
//

import SwiftUI

struct TransactionRow: View {
    let transaction: Transaction
    
    var body: some View {
        HStack(spacing: 12) {
            // Icon
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(transaction.isEarning ? AppColors.successGradient : AppColors.dangerGradient)
                    .frame(width: 56, height: 56)
                    .shadow(color: .black.opacity(0.1), radius: 6, x: 0, y: 3)
                
                Image(systemName: transaction.isEarning ? "plus" : "minus")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.white)
            }
            
            // Title and date
            VStack(alignment: .leading, spacing: 4) {
                Text(transaction.title)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(AppColors.textDark)
                
                Text(transaction.formattedDate)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(AppColors.textSecondary)
            }
            
            Spacer()
            
            // Amount
            Text(transaction.formattedAmount)
                .font(.system(size: 24, weight: .black))
                .foregroundColor(transaction.isEarning ? Color(hex: "00A63E") : Color(hex: "E7000B"))
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(AppColors.cardBorder, lineWidth: 3)
        )
        .shadow(color: .black.opacity(0.08), radius: 10, x: 0, y: 5)
    }
}

#Preview {
    ZStack {
        AppColors.backgroundGradient
            .ignoresSafeArea()
        
        VStack(spacing: 12) {
            ForEach(Transaction.sampleTransactions) { transaction in
                TransactionRow(transaction: transaction)
            }
        }
        .padding()
    }
}
