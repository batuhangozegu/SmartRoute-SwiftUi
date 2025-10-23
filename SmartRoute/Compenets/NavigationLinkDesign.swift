//
//  NavigationLinkDesign.swift
//  SmartRoute
//
//  Created by Batuhan Gözegü on 16.10.2025.
//

import SwiftUI

struct NavigationLinkDesign: View {
    let linkText: String
    let linkGradientColors: [Color]
    let gradientStartPoint: UnitPoint
    let gradientEndPoint: UnitPoint
    
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
        
        var maxButtonWidth: CGFloat {
            horizontalSizeClass == .regular ? 500 : .infinity
        }
    
    var body: some View {
        Text(linkText)
            .frame(maxWidth: maxButtonWidth)
           
            .font(.system(size: 20,weight: .bold))
            .foregroundStyle(.white)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 50)
                    .fill(
                        LinearGradient(
                            colors: linkGradientColors,
                            startPoint: gradientStartPoint ,
                            endPoint: gradientEndPoint)
                        
                    )
            )
    }
}

#Preview {
    NavigationLinkDesign(linkText: "TEST",
                         linkGradientColors: [.primaryTurquoise,
                                              .teal400],gradientStartPoint: .leading,
                         gradientEndPoint: .trailing)
}
