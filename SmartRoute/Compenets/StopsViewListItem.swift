//
//  StopsViewListItem.swift
//  SmartRoute
//
//  Created by Batuhan Gözegü on 17.10.2025.
//

import SwiftUI

struct StopsViewListItem: View {
    
    let placeName: String
    let placeCategory: String
    let rating: Double
    let placeImage: String
    @Binding var isSelected: Bool
    
    var body: some View {
        HStack(spacing: 12){
            
            Image(systemName: isSelected ? "checkmark.square.fill" : "square")
                            .frame(width: 50, height: 50)
                            .foregroundColor(isSelected ? Color(hex:"ff8c6b") : .gray.opacity(0.3))
                        
            
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.teal400.opacity(0.2),
                                Color(hex: "#FFA07A").opacity(0.1)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 70, height: 70)
                
                Image(systemName: placeImage)
                    .font(.title2)
                    .foregroundColor(.teal400)
            }//zstack
            
            VStack(alignment: .leading,spacing:8){
                Text(placeName)
                    .font(.headline)
                Text(placeCategory)
                    .font(.caption)
                    .foregroundStyle(.gray)
            }
            .frame(maxWidth: .infinity,alignment: .leading)
            Spacer()
            
            Text("\(rating.formatted())")
                .foregroundStyle(Color.teal400)
                .padding(.vertical,4)
                .padding(.horizontal)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.teal400.opacity(0.1))
                )
            
        }//hstack
        .onTapGesture {
            isSelected.toggle()
        }
    }
}

#Preview {
    StopsViewListItem(placeName: "Ayasofya", placeCategory: "Müze", rating: 4.5, placeImage: "building.2.fill", isSelected: .constant(false))
}
