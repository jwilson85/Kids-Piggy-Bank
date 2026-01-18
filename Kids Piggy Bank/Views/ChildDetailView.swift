//
//  ChildDetailView.swift
//  Kids Piggy Bank
//

import SwiftUI

struct ChildDetailView: View {
    @Bindable var viewModel: PiggyBankViewModel
    let kid: Kid
    @Environment(\.dismiss) private var dismiss
    
    @State private var showingAddMoney = false
    @State private var showingTakeMoney = false
    @State private var showingChores = false
    @State private var moneyAmount = ""
    @State private var transactionTitle = ""
    @State private var selectedChore: Chore?
    
    private var currentKid: Kid {
        viewModel.getKid(by: kid.id) ?? kid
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
                .offset(x: -120, y: 500)
            
            // Decorative emojis
            VStack {
                HStack {
                    Spacer()
                    Text("💰")
                        .font(.system(size: 36))
                        .opacity(0.1)
                        .offset(x: 20, y: 250)
                }
                Spacer()
                HStack {
                    Text("✨")
                        .font(.system(size: 30))
                        .opacity(0.1)
                        .offset(x: -10, y: -100)
                    Spacer()
                }
            }
            
            VStack(spacing: 0) {
                // Header
                headerView
                
                // Content
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 24) {
                        // Piggy Bank Illustration
                        PiggyBankCard(fillPercentage: currentKid.fillPercentage)
                        
                        // Balance Card
                        balanceCard
                        
                        // View Summary Button
                        viewSummaryButton
                        
                        // Recent Activity
                        recentActivitySection
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 24)
                    .padding(.bottom, 40)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .sheet(isPresented: $showingAddMoney) {
            addMoneySheet
        }
        .sheet(isPresented: $showingTakeMoney) {
            takeMoneySheet
        }
        .sheet(isPresented: $showingChores) {
            ManageChoresView(viewModel: viewModel)
        }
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
                        Text(currentKid.name)
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                            .shadow(color: .black.opacity(0.15), radius: 4, x: 0, y: 2)
                        
                        Text("🐷 Piggy Bank")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Color(hex: "FCE7F3"))
                    }
                }
                
                Spacer()
                
                // Settings button
                HeaderButtonStyle(systemName: "gearshape.fill") {
                    showingChores = true
                }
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
    
    // MARK: - Balance Card
    private var balanceCard: some View {
        ZStack {
            // Decorative elements
            VStack {
                HStack {
                    Spacer()
                    Text("🪙")
                        .font(.system(size: 24))
                        .opacity(0.2)
                }
                Spacer()
                HStack {
                    Spacer()
                    ZStack {
                        Circle()
                            .fill(Color.white.opacity(0.1))
                            .frame(width: 48, height: 48)
                        
                        Text("$")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(Color(hex: "D97706"))
                    }
                    .rotationEffect(.degrees(12))
                    .offset(x: 20, y: 20)
                }
            }
            .padding(8)
            
            VStack(alignment: .leading, spacing: 8) {
                HStack(spacing: 8) {
                    Text("💰")
                        .font(.system(size: 20))
                    Text("Current Balance")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                }
                
                Text(currentKid.formattedBalance)
                    .font(.system(size: 60, weight: .black))
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.1), radius: 9, x: 0, y: 7)
                
                // Action buttons
                HStack(spacing: 16) {
                    // Add button
                    Button {
                        showingAddMoney = true
                    } label: {
                        HStack(spacing: 8) {
                            ZStack {
                                Circle()
                                    .fill(AppColors.successGreen)
                                    .frame(width: 32, height: 32)
                                
                                Image(systemName: "plus")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(.white)
                            }
                            
                            Text("Add")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(AppColors.textPrimary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
                    }
                    
                    // Take out button
                    Button {
                        showingTakeMoney = true
                    } label: {
                        HStack(spacing: 8) {
                            ZStack {
                                Circle()
                                    .fill(AppColors.dangerRed)
                                    .frame(width: 32, height: 32)
                                
                                Image(systemName: "minus")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(.white)
                            }
                            
                            Text("Take Out")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(AppColors.textPrimary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(24)
        }
        .background(AppColors.savingsCardGradient)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: .black.opacity(0.15), radius: 25, x: 0, y: 12)
    }
    
    // MARK: - View Summary Button
    private var viewSummaryButton: some View {
        NavigationLink(value: "summary-\(currentKid.id.uuidString)") {
            HStack {
                HStack(spacing: 12) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(.white)
                            .frame(width: 48, height: 48)
                            .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
                        
                        Image(systemName: "chart.line.uptrend.xyaxis")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(Color(hex: "51A2FF"))
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("View Summary")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.white)
                            .shadow(color: .black.opacity(0.1), radius: 1, x: 0, y: 1)
                        
                        Text("📊 See progress!")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.white.opacity(0.8))
                    }
                }
                
                Spacer()
                
                Text("📈")
                    .font(.system(size: 24))
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 20)
            .background(AppColors.viewSummaryGradient)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            .overlay(
                RoundedRectangle(cornerRadius: 24)
                    .stroke(Color(hex: "BEDBFF"), lineWidth: 3)
            )
            .shadow(color: .black.opacity(0.15), radius: 15, x: 0, y: 8)
        }
        .buttonStyle(.plain)
    }
    
    // MARK: - Recent Activity
    private var recentActivitySection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 8) {
                Text("📝")
                    .font(.system(size: 24))
                Text("Recent Activity")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(AppColors.textPrimary)
            }
            
            if currentKid.transactions.isEmpty {
                emptyActivityView
            } else {
                VStack(spacing: 12) {
                    ForEach(currentKid.transactions.prefix(5)) { transaction in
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
            
            Text("No activity yet")
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(AppColors.textSecondary)
            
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
    
    // MARK: - Add Money Sheet
    private var addMoneySheet: some View {
        NavigationStack {
            VStack(spacing: 24) {
                // Quick chore selection
                VStack(alignment: .leading, spacing: 12) {
                    Text("Select a chore")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(AppColors.textSecondary)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(viewModel.chores) { chore in
                                Button {
                                    selectedChore = chore
                                    moneyAmount = String(format: "%.2f", chore.dollarValue)
                                    transactionTitle = chore.name
                                } label: {
                                    VStack(spacing: 4) {
                                        Text(chore.name)
                                            .font(.system(size: 14, weight: .bold))
                                            .foregroundColor(selectedChore?.id == chore.id ? .white : AppColors.textPrimary)
                                        
                                        Text("$\(String(format: "%.2f", chore.dollarValue))")
                                            .font(.system(size: 12, weight: .medium))
                                            .foregroundColor(selectedChore?.id == chore.id ? .white.opacity(0.9) : AppColors.successGreen)
                                    }
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 12)
                                    .background(selectedChore?.id == chore.id ? AppColors.primaryGradient : LinearGradient(colors: [Color(hex: "F3F4F6")], startPoint: .top, endPoint: .bottom))
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                }
                            }
                        }
                    }
                }
                
                // Custom amount
                VStack(alignment: .leading, spacing: 8) {
                    Text("Or enter custom amount")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(AppColors.textSecondary)
                    
                    HStack {
                        Text("$")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(AppColors.textSecondary)
                        
                        TextField("0.00", text: $moneyAmount)
                            .font(.system(size: 24, weight: .bold))
                            .keyboardType(.decimalPad)
                    }
                    .padding()
                    .background(Color(hex: "F9FAFB"))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color(hex: "E5E7EB"), lineWidth: 1)
                    )
                }
                
                // Title
                VStack(alignment: .leading, spacing: 8) {
                    Text("What's this for?")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(AppColors.textSecondary)
                    
                    TextField("e.g., Clean room", text: $transactionTitle)
                        .font(.system(size: 18))
                        .padding()
                        .background(Color(hex: "F9FAFB"))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color(hex: "E5E7EB"), lineWidth: 1)
                        )
                }
                
                Spacer()
                
                // Add button
                Button {
                    if let amount = Double(moneyAmount), !transactionTitle.isEmpty {
                        viewModel.addMoney(to: currentKid.id, amount: amount, title: transactionTitle)
                        moneyAmount = ""
                        transactionTitle = ""
                        selectedChore = nil
                        showingAddMoney = false
                    }
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 20))
                        Text("Add Money")
                            .font(.system(size: 18, weight: .bold))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(AppColors.successGradient)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .disabled(moneyAmount.isEmpty || transactionTitle.isEmpty)
                .opacity(moneyAmount.isEmpty || transactionTitle.isEmpty ? 0.5 : 1)
            }
            .padding(24)
            .navigationTitle("Add Money 💰")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        showingAddMoney = false
                    }
                }
            }
        }
        .presentationDetents([.large])
    }
    
    // MARK: - Take Money Sheet
    private var takeMoneySheet: some View {
        NavigationStack {
            VStack(spacing: 24) {
                // Amount field
                VStack(alignment: .leading, spacing: 8) {
                    Text("How much?")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(AppColors.textSecondary)
                    
                    HStack {
                        Text("$")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(AppColors.textSecondary)
                        
                        TextField("0.00", text: $moneyAmount)
                            .font(.system(size: 24, weight: .bold))
                            .keyboardType(.decimalPad)
                    }
                    .padding()
                    .background(Color(hex: "F9FAFB"))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color(hex: "E5E7EB"), lineWidth: 1)
                    )
                }
                
                // Title
                VStack(alignment: .leading, spacing: 8) {
                    Text("What's this for?")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(AppColors.textSecondary)
                    
                    TextField("e.g., Bought toy", text: $transactionTitle)
                        .font(.system(size: 18))
                        .padding()
                        .background(Color(hex: "F9FAFB"))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color(hex: "E5E7EB"), lineWidth: 1)
                        )
                }
                
                // Available balance note
                Text("Available: \(currentKid.formattedBalance)")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(AppColors.textSecondary)
                
                Spacer()
                
                // Take out button
                Button {
                    if let amount = Double(moneyAmount), !transactionTitle.isEmpty {
                        viewModel.takeMoney(from: currentKid.id, amount: amount, title: transactionTitle)
                        moneyAmount = ""
                        transactionTitle = ""
                        showingTakeMoney = false
                    }
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "minus.circle.fill")
                            .font(.system(size: 20))
                        Text("Take Out Money")
                            .font(.system(size: 18, weight: .bold))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(AppColors.dangerGradient)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .disabled(moneyAmount.isEmpty || transactionTitle.isEmpty)
                .opacity(moneyAmount.isEmpty || transactionTitle.isEmpty ? 0.5 : 1)
            }
            .padding(24)
            .navigationTitle("Take Out Money 🛍️")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        showingTakeMoney = false
                    }
                }
            }
        }
        .presentationDetents([.medium])
    }
}

#Preview {
    NavigationStack {
        ChildDetailView(viewModel: PiggyBankViewModel(), kid: Kid.sampleKids[0])
    }
}
