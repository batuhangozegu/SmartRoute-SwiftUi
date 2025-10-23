//
//  CustomTextField.swift
//  SmartRoute
//
//  Created by Batuhan Gözegü on 16.10.2025.
//

import SwiftUI

struct CustomTextField: View {
    
    var placeHolder: String
    @Binding var text: String
    var icon: String? = nil
    var placeholderColor: Color = Color.teal400.opacity(0.6)
    
    var body: some View {
        HStack(spacing: 12){
            
            if let icon = icon {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundStyle(Color.teal400)
            }
            ZStack(alignment: .leading) {
            
                if text.isEmpty {
                    Text(placeHolder)
                        .font(.system(size: 16))
                        .foregroundColor(placeholderColor)
                }
                
                TextField("", text: $text)
                    .font(.system(size: 16,weight: .medium))
                    .foregroundStyle(Color.teal400.opacity(0.95))
            }
            
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.teal400.opacity(0.12))
                .shadow(color: Color.white.opacity(0.6), radius: 6, x: 0, y: 3)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(style: StrokeStyle(lineWidth: 0.5))
                .foregroundColor(Color.teal400.opacity(0.6))
                .shadow(color: Color.teal400, radius: 2,x: 0, y: 1)
        )
        
    }
}

#Preview {
    CustomTextField(placeHolder: "Başlangıç Şehri", text: .constant(""), icon: "location.fill")
}
