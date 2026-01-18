//
//  SummaryView.swift
//  Kids Piggy Bank
//

import SwiftUI

enum TimePeriod: String, CaseIterable {
    case week = "This Week"
    case month = "This Month"
    
    var emoji: String {
        switch self {
        case .week: return "📅"
        case .month: return "📆"
        }
    }
}

struct SummaryView: View {
    @Bindable var viewModel: PiggyBankViewModel
    let kid: Kid
    @Environment(\.dismiss) private var dismiss
    
    @State private var selectedPeriod: TimePeriod = .week
    
    private var currentKid: Kid {
        viewModel.getKid(by: kid.id) ?? kid
    }
    
    private var addedAmount: Double {
        selectedPeriod == .week ? currentKid.weeklyAdded : currentKid.monthlyAdded
    }
    
    private var spentAmount: Double {
        selectedPeriod == .week ? currentKid.weeklySpent : currentKid.monthlySpent
    }
    
    private var netChange: Double {
        addedAmount - spentAmount
    }
    
    private var periodTransactions: [Transaction] {
        selectedPeriod == .week
            ? viewModel.getWeeklyTransactions(for: currentKid)
            : viewModel.getMonthlyTransactions(for: currentKid)
    }
    
    var body: some View {
        ZStack {
            // Background gradient
            AppColors.backgroundGradient
                .ignoresSafeArea()
            
            // Decorative blurs
            Circle()
                .fill(Color(hex: "FDA5D5"))
                .frame(width: 128, height: 128)
                .blur(radius: 64)
                .opacity(0.2)
                .offset(x: 120, y: -300)
            
            Circle()
                .fill(Color(hex: "FFDF20"))
                .frame(width: 160, height: 160)
                .blur(radius: 64)
                .opacity(0.2)
                .offset(x: -120, y: 400)
            
            VStack(spacing: 0) {
                // Header
                headerView
                
                // Content
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 24) {
                        // Piggy Bank (smaller)
                        smallPiggyBank
                        
                        // Time period picker
                        timePeriodPicker
                        
                        // Stats cards
                        statsSection
                        
                        // Net change card
                        NetChangeCard(amount: netChange)
                        
                        // Activity section
                        activitySection
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 24)
                    .padding(.bottom, 40)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
    
    // MARK: - Header
    private var headerView: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                // Back button
                HeaderButtonStyle(systemName: "chevron.left") {
                    dismiss()
                }
                
                // Avatar and name
                HStack(spacing: 12) {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [Color(hex: "FDA5D5"), Color(hex: "FB64B6")],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 56, height: 56)
                        
                        Text(currentKid.emoji)
                            .font(.system(size: 30))
                    }
                    .overlay(
                        Circle()
                            .stroke(Color.white, lineWidth: 3)
                    )
                    .shadow(color: .black.opacity(0.15), radius: 10, x: 0, y: 4)
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text("\(currentKid.name)'s Summary")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                            .shadow(color: .black.opacity(0.15), radius: 4, x: 0, y: 2)
                        
                        Text("📊 \(selectedPeriod.rawValue)")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Color(hex: "FCE7F3"))
                    }
                }
                
                Spacer()
            }
            .padding(.horizontal, 24)
            .padding(.top, 24)
            .padding(.bottom, 20)
            
            // Curved bottom edge
            Rectangle()
                .fill(AppColors.backgroundGradient)
                .frame(height: 16)
                .mask(
                    VStack(spacing: 0) {
                        Rectangle()
                            .frame(height: 16)
                            .clipShape(
                                .rect(
                                    topLeadingRadius: 24,
                                    bottomLeadingRadius: 0,
                                    bottomTrailingRadius: 0,
                                    topTrailingRadius: 24
                                )
                            )
                    }
                )
        }
        .background(AppColors.primaryGradient)
        .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)
    }
    
    // MARK: - Small Piggy Bank
    private var smallPiggyBank: some View {
        ZStack {
            // Decorative chart emoji
            VStack {
                HStack {
                    Spacer()
                    Text("📊")
                        .font(.system(size: 30))
                        .opacity(0.55)
                }
                Spacer()
            }
            .padding(.trailing, -10)
            .padding(.top, -10)
            
            PiggyBankIllustration(fillPercentage: currentKid.fillPercentage, size: 140)
                .padding(.vertical, 10)
        }
        .frame(maxWidth: 260)
        .padding(.vertical, 20)
        .background(Color.white.opacity(0.6))
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(AppColors.cardBorder, lineWidth: 3)
        )
        .shadow(color: .black.opacity(0.15), radius: 25, x: 0, y: 12)
    }
    
    // MARK: - Time Period Picker
    private var timePeriodPicker: some View {
        HStack(spacing: 4) {
            ForEach(TimePeriod.allCases, id: \.self) { period in
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        selectedPeriod = period
                    }
                } label: {
                    Text("\(period.emoji) \(period.rawValue)")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(selectedPeriod == period ? .white : Color(hex: "4A5565"))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            selectedPeriod == period
                                ? AppColors.primaryGradient
                                : LinearGradient(colors: [.clear], startPoint: .top, endPoint: .bottom)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        .shadow(color: selectedPeriod == period ? .black.opacity(0.1) : .clear, radius: 4, x: 0, y: 2)
                }
            }
        }
        .padding(5)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(AppColors.cardBorder, lineWidth: 3)
        )
        .shadow(color: .black.opacity(0.08), radius: 10, x: 0, y: 5)
    }
    
    // MARK: - Stats Section
    private var statsSection: some View {
        HStack(spacing: 16) {
            StatCard(type: .added, amount: addedAmount)
            StatCard(type: .spent, amount: spentAmount)
        }
    }
    
    // MARK: - Activity Section
    private var activitySection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 8) {
                Text("📝")
                    .font(.system(size: 24))
                Text("\(selectedPeriod.rawValue) Activity")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(AppColors.textPrimary)
            }
            
            if periodTransactions.isEmpty {
                emptyActivityView
            } else {
                VStack(spacing: 12) {
                    ForEach(periodTransactions) { transaction in
                        TransactionRow(transaction: transaction)
                    }
                }
            }
        }
    }
    
    private var emptyActivityView: some View {
        VStack(spacing: 12) {
            Text("🤷")
                .font(.system(size: 48))
            
            Text("No transactions \(selectedPeriod == .week ? "this week" : "this month")")
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(Color(hex: "4A5565"))
                .multilineTextAlignment(.center)
            
            Text("Start earning money! 💪")
                .font(.system(size: 14))
                .foregroundColor(AppColors.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
        .background(.white.opacity(0.8))
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(AppColors.cardBorder, lineWidth: 3)
        )
        .shadow(color: .black.opacity(0.08), radius: 10, x: 0, y: 5)
    }
}

#Preview {
    NavigationStack {
        SummaryView(viewModel: PiggyBankViewModel(), kid: Kid.sampleKids[0])
    }
}
