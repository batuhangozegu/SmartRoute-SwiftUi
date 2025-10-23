//
//  CreateRoute.swift
//  SmartRoute
//
//  Created by Batuhan Gözegü on 16.10.2025.
//

import SwiftUI

struct CreateRoute: View {
    
    @State private var startcity = ""
    @State private var endcity = ""
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        AdaptiveContainer(gradient:
                            LinearGradient(
                                colors: [
                                    Color.primaryTurquoise.opacity(0.1),
                                    Color.teal400.opacity(0.05)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        ){
            VStack(spacing: 20){
                
               CustomTextField(
                    placeHolder: "Başlangıç Şehri",
                    text: $startcity,
                    icon: "location.fill"
               )//customtextfield
                CustomTextField(
                    placeHolder: "Bitiş Şehri",
                    text: $endcity,
                    icon: "location.fill"
                )//customtextfield
                
                if startcity == "" && endcity == ""{
                    MapPlaceHolder()
                }else {
                    RouteLineAnimation(startCity: startcity, endCity: endcity)
                }
                
                Spacer()
                
                NavigationLink(destination: SelectStopsView()){
                    NavigationLinkDesign(
                        linkText: "Turistik Yerleri Bul",
                        linkGradientColors: [
                            .teal400,
                            Color(hex: "#FFA07A"),
                            Color(hex:"ff8c6b")
                        ],
                        gradientStartPoint: .topLeading,
                        gradientEndPoint: .bottomTrailing
                    )//navigationLinkDesign
                }//navigationLink
                
                
            }//vstack
            .navigationTitle("Rota Oluştur")
            .navigationBarBackButtonHidden(true)
            .toolbar{
                ToolbarItem(placement: .topBarLeading ) {
                    Button(action: {dismiss()}){
                        Image(systemName: "chevron.left")
                    }
                    .tint(.black)
                }//toolbaritem
            }//toolbar
        }//adaptiveContainer
    }
}

#Preview {
    CreateRoute()
}
