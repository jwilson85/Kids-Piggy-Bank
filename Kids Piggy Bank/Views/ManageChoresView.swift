//
//  ManageChoresView.swift
//  Kids Piggy Bank
//

import SwiftUI

struct ManageChoresView: View {
    @Bindable var viewModel: PiggyBankViewModel
    @Environment(\.dismiss) private var dismiss
    
    @State private var showingAddChore = false
    @State private var showingEditChore = false
    @State private var editingChore: Chore?
    @State private var newChoreName = ""
    @State private var newChoreValue = ""
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Background gradient
                AppColors.backgroundGradient
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header
                    headerView
                    
                    // Chore list
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 12) {
                            ForEach(viewModel.chores) { chore in
                                choreRow(chore)
                            }
                        }
                        .padding(.horizontal, 24)
                        .padding(.top, 24)
                        .padding(.bottom, 100)
                    }
                    
                    // Add button at bottom
                    addChoreButton
                }
            }
            .navigationBarHidden(true)
        }
        .sheet(isPresented: $showingAddChore) {
            addChoreSheet
        }
        .sheet(isPresented: $showingEditChore) {
            editChoreSheet
        }
    }
    
    // MARK: - Header
    private var headerView: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                // Close button
                Button {
                    dismiss()
                } label: {
                    ZStack {
                        Circle()
                            .fill(Color.white.opacity(0.2))
                            .frame(width: 48, height: 48)
                        
                        Image(systemName: "xmark")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                    }
                    .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
                }
                
                // Title
                HStack(spacing: 8) {
                    Text("⚡")
                        .font(.system(size: 20))
                    Text("Manage Chores")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.15), radius: 4, x: 0, y: 2)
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
    
    // MARK: - Chore Row
    private func choreRow(_ chore: Chore) -> some View {
        HStack(spacing: 12) {
            // Chore info
            VStack(alignment: .leading, spacing: 4) {
                Text(chore.name)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(AppColors.textDark)
                
                Text("$\(String(format: "%.2f", chore.dollarValue))")
                    .font(.system(size: 20, weight: .black))
                    .foregroundColor(AppColors.successGreen)
            }
            
            Spacer()
            
            // Edit button
            Button {
                editingChore = chore
                newChoreName = chore.name
                newChoreValue = String(format: "%.2f", chore.dollarValue)
                showingEditChore = true
            } label: {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(hex: "EEF2FF"))
                        .frame(width: 44, height: 44)
                    
                    Image(systemName: "pencil")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(Color(hex: "6366F1"))
                }
            }
            
            // Delete button
            Button {
                viewModel.deleteChore(chore)
            } label: {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(hex: "FEE2E2"))
                        .frame(width: 44, height: 44)
                    
                    Image(systemName: "trash")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(Color(hex: "DC2626"))
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 20)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: .black.opacity(0.08), radius: 10, x: 0, y: 5)
    }
    
    // MARK: - Add Chore Button
    private var addChoreButton: some View {
        VStack {
            Button {
                newChoreName = ""
                newChoreValue = ""
                showingAddChore = true
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: "plus")
                        .font(.system(size: 18, weight: .bold))
                    Text("Add New Chore")
                        .font(.system(size: 18, weight: .bold))
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(AppColors.primaryGradient)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .shadow(color: AppColors.primaryPinkStart.opacity(0.4), radius: 10, x: 0, y: 5)
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 16)
            .background(
                LinearGradient(
                    colors: [AppColors.backgroundPink.opacity(0), AppColors.backgroundPink],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
        }
    }
    
    // MARK: - Add Chore Sheet
    private var addChoreSheet: some View {
        NavigationStack {
            VStack(spacing: 24) {
                // Chore name
                VStack(alignment: .leading, spacing: 8) {
                    Text("Chore name")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(AppColors.textSecondary)
                    
                    TextField("e.g., Take out trash", text: $newChoreName)
                        .font(.system(size: 18))
                        .padding()
                        .background(Color(hex: "F9FAFB"))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color(hex: "E5E7EB"), lineWidth: 1)
                        )
                }
                
                // Dollar value
                VStack(alignment: .leading, spacing: 8) {
                    Text("Dollar value")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(AppColors.textSecondary)
                    
                    HStack {
                        Text("$")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(AppColors.textSecondary)
                        
                        TextField("0.00", text: $newChoreValue)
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
                
                Spacer()
                
                // Add button
                Button {
                    if let value = Double(newChoreValue), !newChoreName.isEmpty {
                        viewModel.addChore(name: newChoreName, dollarValue: value)
                        showingAddChore = false
                    }
                } label: {
                    Text("Add Chore")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(AppColors.primaryGradient)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .disabled(newChoreName.isEmpty || newChoreValue.isEmpty)
                .opacity(newChoreName.isEmpty || newChoreValue.isEmpty ? 0.5 : 1)
            }
            .padding(24)
            .navigationTitle("Add Chore ⭐")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        showingAddChore = false
                    }
                }
            }
        }
        .presentationDetents([.medium])
    }
    
    // MARK: - Edit Chore Sheet
    private var editChoreSheet: some View {
        NavigationStack {
            VStack(spacing: 24) {
                // Chore name
                VStack(alignment: .leading, spacing: 8) {
                    Text("Chore name")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(AppColors.textSecondary)
                    
                    TextField("e.g., Take out trash", text: $newChoreName)
                        .font(.system(size: 18))
                        .padding()
                        .background(Color(hex: "F9FAFB"))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color(hex: "E5E7EB"), lineWidth: 1)
                        )
                }
                
                // Dollar value
                VStack(alignment: .leading, spacing: 8) {
                    Text("Dollar value")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(AppColors.textSecondary)
                    
                    HStack {
                        Text("$")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(AppColors.textSecondary)
                        
                        TextField("0.00", text: $newChoreValue)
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
                
                Spacer()
                
                // Save button
                Button {
                    if let value = Double(newChoreValue), !newChoreName.isEmpty, var chore = editingChore {
                        chore.name = newChoreName
                        chore.dollarValue = value
                        viewModel.updateChore(chore)
                        showingEditChore = false
                    }
                } label: {
                    Text("Save Changes")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(AppColors.primaryGradient)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .disabled(newChoreName.isEmpty || newChoreValue.isEmpty)
                .opacity(newChoreName.isEmpty || newChoreValue.isEmpty ? 0.5 : 1)
            }
            .padding(24)
            .navigationTitle("Edit Chore ✏️")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        showingEditChore = false
                    }
                }
            }
        }
        .presentationDetents([.medium])
    }
}

#Preview {
    ManageChoresView(viewModel: PiggyBankViewModel())
}
