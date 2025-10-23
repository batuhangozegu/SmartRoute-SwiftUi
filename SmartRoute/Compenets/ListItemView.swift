//
//  ListItemView.swift
//  SmartRoute
//
//  Created by Batuhan Gözegü on 16.10.2025.
//

import SwiftUI

struct ListItemView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "calendar")
                    .foregroundStyle(Color.teal400)
                    .font(.system(size: 14))
                
                Text("16-10-2025 Tarihinde oluşturuldu.")
                    .font(.system(size: 12))
                    .foregroundStyle(Color.teal400)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundStyle(.secondary)
                    .font(.system(size: 14))
            }
            
            Divider()
            
            HStack(alignment: .center, spacing: 8) {
                Image(systemName: "mappin.circle.fill")
                    .foregroundStyle(Color.primaryTurquoise)
                    .font(.system(size: 24))
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("İstanbul - Konya")
                        .font(.system(size: 20, weight: .bold))
                    
                    HStack(spacing: 12) {
                        Label("2 gün", systemImage: "clock")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(.secondary)
                        
                        Label("345 km", systemImage: "road.lanes")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(.secondary)
                    }
                }
                
                Spacer()
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(
            LinearGradient(
                colors: [Color.white, Color.gray.opacity(0.02)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(16)
        .shadow(
            color: Color.black.opacity(0.08),
            radius: 12,
            x: 0,
            y: 6
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.black.opacity(0.05), lineWidth: 1)
        )
    }
}

#Preview {
    ListItemView()
}
