//
//  KidCard.swift
//  Kids Piggy Bank
//

import SwiftUI

struct KidCard: View {
    let kid: Kid
    
    var body: some View {
        HStack {
            // Avatar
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
                
                Text(kid.emoji)
                    .font(.system(size: 28))
            }
            .overlay(
                Circle()
                    .stroke(Color.white, lineWidth: 3)
            )
            .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
            
            // Name and balance
            VStack(alignment: .leading, spacing: 4) {
                Text(kid.name)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(AppColors.textDark)
                
                HStack(spacing: 4) {
                    Text("🐷")
                        .font(.system(size: 16))
                    Text(kid.formattedBalance)
                        .font(.system(size: 24, weight: .black))
                        .foregroundColor(Color(hex: "E60076"))
                }
            }
            
            Spacer()
            
            // Arrow
            Circle()
                .stroke(Color(hex: "E60076"), lineWidth: 2)
                .frame(width: 40, height: 40)
                .overlay(
                    Image(systemName: "chevron.right")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(Color(hex: "E60076"))
                )
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background(kid.backgroundColor.gradient)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(kid.backgroundColor.borderColor, lineWidth: 3)
        )
        .shadow(color: .black.opacity(0.08), radius: 10, x: 0, y: 5)
    }
}

#Preview {
    ZStack {
        AppColors.backgroundGradient
            .ignoresSafeArea()
        
        VStack(spacing: 16) {
            ForEach(Kid.sampleKids) { kid in
                KidCard(kid: kid)
            }
        }
        .padding()
    }
}
