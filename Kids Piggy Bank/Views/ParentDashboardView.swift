//
//  ParentDashboardView.swift
//  Kids Piggy Bank
//

import SwiftUI

struct ParentDashboardView: View {
    @Bindable var viewModel: PiggyBankViewModel
    @State private var showingAddKid = false
    @State private var newKidName = ""
    @State private var newKidEmoji = "👦"
    
    let emojiOptions = ["👦", "👧", "🧒", "👶", "🧒🏻", "👦🏻", "👧🏻", "👦🏽", "👧🏽", "👦🏿", "👧🏿"]
    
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
                        // Total Savings Card
                        totalSavingsCard
                        
                        // Kids Section
                        kidsSection
                        
                        // Add Another Kid Button
                        addKidButton
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 24)
                    .padding(.bottom, 40)
                }
            }
        }
        .sheet(isPresented: $showingAddKid) {
            addKidSheet
        }
    }
    
    // MARK: - Header
    private var headerView: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                // Piggy bank icon
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.white.opacity(0.2))
                        .frame(width: 48, height: 48)
                    
                    Image("PiggyBank")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 36, height: 28)
                }
                .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
                
                // Title
                VStack(alignment: .leading, spacing: 2) {
                    Text("Piggy Bank")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.15), radius: 4, x: 0, y: 2)
                    
                    Text("Parent Dashboard 👋")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(Color(hex: "FCE7F3"))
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
    
    // MARK: - Total Savings Card
    private var totalSavingsCard: some View {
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
            }
            .padding(8)
            
            VStack(alignment: .leading, spacing: 8) {
                HStack(spacing: 8) {
                    Text("🏦")
                        .font(.system(size: 20))
                    Text("Total Family Savings")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                }
                
                Text(viewModel.formattedTotalSavings)
                    .font(.system(size: 60, weight: .black))
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.1), radius: 9, x: 0, y: 7)
                
                HStack(spacing: 4) {
                    Text("⭐")
                        .font(.system(size: 14))
                    Text("Great job saving!")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white.opacity(0.9))
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(24)
        }
        .background(AppColors.savingsCardGradient)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: .black.opacity(0.15), radius: 15, x: 0, y: 10)
    }
    
    // MARK: - Kids Section
    private var kidsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 8) {
                Text("👦")
                    .font(.system(size: 24))
                Text("Kids' Piggy Banks")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(AppColors.textPrimary)
            }
            
            VStack(spacing: 12) {
                ForEach(viewModel.kids) { kid in
                    NavigationLink(value: kid) {
                        KidCard(kid: kid)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
    
    // MARK: - Add Kid Button
    private var addKidButton: some View {
        Button {
            showingAddKid = true
        } label: {
            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(Color(hex: "E60076"))
                        .frame(width: 32, height: 32)
                    
                    Image(systemName: "plus")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                }
                
                Text("Add Another Kid")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(AppColors.textPrimary)
                
                Text("👦")
                    .font(.system(size: 20))
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            .overlay(
                RoundedRectangle(cornerRadius: 24)
                    .stroke(AppColors.cardBorder, lineWidth: 3)
            )
            .shadow(color: .black.opacity(0.08), radius: 10, x: 0, y: 5)
        }
    }
    
    // MARK: - Add Kid Sheet
    private var addKidSheet: some View {
        NavigationStack {
            VStack(spacing: 24) {
                // Emoji picker
                VStack(spacing: 12) {
                    Text("Choose an avatar")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(AppColors.textSecondary)
                    
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 6), spacing: 12) {
                        ForEach(emojiOptions, id: \.self) { emoji in
                            Button {
                                newKidEmoji = emoji
                            } label: {
                                Text(emoji)
                                    .font(.system(size: 32))
                                    .frame(width: 50, height: 50)
                                    .background(newKidEmoji == emoji ? Color(hex: "FCE7F3") : Color.clear)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(newKidEmoji == emoji ? AppColors.primaryPinkStart : Color.clear, lineWidth: 2)
                                    )
                            }
                        }
                    }
                }
                
                // Name field
                VStack(alignment: .leading, spacing: 8) {
                    Text("Kid's name")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(AppColors.textSecondary)
                    
                    TextField("Enter name", text: $newKidName)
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
                    if !newKidName.isEmpty {
                        viewModel.addKid(name: newKidName, emoji: newKidEmoji)
                        newKidName = ""
                        newKidEmoji = "👦"
                        showingAddKid = false
                    }
                } label: {
                    Text("Add Kid")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(AppColors.primaryGradient)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .disabled(newKidName.isEmpty)
                .opacity(newKidName.isEmpty ? 0.5 : 1)
            }
            .padding(24)
            .navigationTitle("Add a Kid")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        showingAddKid = false
                    }
                }
            }
        }
        .presentationDetents([.medium])
    }
}

#Preview {
    NavigationStack {
        ParentDashboardView(viewModel: PiggyBankViewModel())
    }
}
