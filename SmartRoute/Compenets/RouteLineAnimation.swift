//
//  RouteLineAnimation.swift
//  SmartRoute
//
//  Created by Batuhan Gözegü on 17.10.2025.
//

import SwiftUI

struct RouteLineAnimation: View {
    let startCity: String
    let endCity: String
    
    var body: some View {
        
        VStack(alignment:.leading ,spacing: 12) {
            HStack{
                Image(systemName: "point.topright.arrow.triangle.backward.to.point.bottomleft.scurvepath")
                    .foregroundStyle(Color.teal400)
                Text("Rota Önizlemesi")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.teal400)
                Spacer()
            }//hstack
            
            ZStack{
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.teal400.opacity(0.1))
                    .frame(height: 200)
                
                HStack(spacing:40) {
                    
                    VStack(spacing: 8){
                        
                        Circle()
                            .fill(.green)
                            .frame(width: 50,height: 50)
                            .overlay(
                                Image(systemName: "location.fill")
                                    .foregroundStyle(.white)
                            )
                        Text(startCity)
                            .font(.caption)
                            .foregroundStyle(Color.teal400)
                        
                    }//vstack -başlangıç
                    
                    
                    VStack(spacing: 8){
                        
                        Circle()
                            .fill(.red)
                            .frame(width: 50,height: 50)
                            .overlay(
                                Image(systemName: "flag.fill")
                                    .foregroundStyle(.white)
                            )
                        Text(endCity)
                            .font(.caption)
                            .foregroundStyle(Color.teal400)
                        
                    }//vstack -bitiş
                }//hstack
            }//zstack
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.teal400.opacity(0.3), lineWidth: 1)
                    .shadow(color: Color.teal400, radius: 2,x: 0, y: 1)
            )//overlay
        }//vstack
    }
}


#Preview {
        RouteLineAnimation(startCity: "İstanbul", endCity: "Ankara")
            .padding()
}

