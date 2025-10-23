//
//  MapPlaceHolder.swift
//  SmartRoute
//
//  Created by Batuhan Gözegü on 17.10.2025.
//

import SwiftUI

struct MapPlaceHolder: View {
    var body: some View {
            VStack(spacing: 16) {
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.teal400.opacity(0.1))
                        .shadow(color: Color.white.opacity(0.6), radius: 6, x: 0, y: 3)
                        .frame(height: 300)
                    
                    VStack(spacing: 12) {
                        Image(systemName: "map")
                            .font(.system(size: 50))
                            .foregroundColor(.teal400.opacity(0.5))
                        Text("Lütfen Şehirleri Giriniz.")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            
                    }
                }
            }
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(style: StrokeStyle(lineWidth: 0.5))
                    .foregroundColor(Color.teal400.opacity(0.6))
                    .shadow(color: Color.teal400, radius: 2,x: 0, y: 1)
            )
        }
}

#Preview {
    MapPlaceHolder()
}
