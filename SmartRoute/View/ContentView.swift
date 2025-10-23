//
//  ContentView.swift
//  SmartRoute
//
//  Created by Batuhan Gözegü on 16.10.2025.
//

import SwiftUI

struct ContentView: View {
    
    var body: some View {
            NavigationStack {
                AdaptiveContainer(iPadMaxWidth:900,
                                  gradient:
                            LinearGradient(
                                colors: [
                                    Color.primaryTurquoise.opacity(0.1),
                                    Color.teal400.opacity(0.05)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        ){
                VStack(spacing: 10){
                    HStack{
                        Spacer()
                        NavigationLink(destination: CreateRoute()){
                            NavigationLinkDesign(
                                linkText: "Yeni Rota Oluştur",
                                linkGradientColors:[.primaryTurquoise,.teal400],
                                gradientStartPoint: .leading,
                                gradientEndPoint: .trailing
                            )
                        }//NavigationLink
                        Spacer()
                    }//HStack
                    .padding(.vertical)
                    VStack(spacing: 16) {
                        Text("Kayıtlı Rotalar")
                            .font(.title.bold())
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                            ListItemView()
                    }
                    
                    Spacer()
                }//VStack
            }//AdaptiveContainer
            .navigationBarTitleDisplayMode(.inline)
            .navigationTitle("Rota Sistemi")
        }//NavigationStack
    }
}

#Preview {
    ContentView()
}
