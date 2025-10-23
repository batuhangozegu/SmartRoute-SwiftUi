import SwiftUI
import MapKit

struct SelectStops: View {
    
    @Binding var navigateToStopsView: Bool
    @State private var selectedStops: Set<String> = []
    @Environment(\.dismiss) var dismiss
    
    let touristPlaces = [
        TouristPlace(id: "1", name: "Sultanahmet Camii", category: "Tarihi Yapı", icon: "building.columns.fill", rating: 4.8),
        TouristPlace(id: "2", name: "Ayasofya", category: "Müze", icon: "building.2.fill", rating: 4.9),
        TouristPlace(id: "3", name: "Topkapı Sarayı", category: "Saray", icon: "crown.fill", rating: 4.7),
        TouristPlace(id: "4", name: "Kapalıçarşı", category: "Alışveriş", icon: "bag.fill", rating: 4.5),
        TouristPlace(id: "5", name: "Galata Kulesi", category: "Tarihi Yapı", icon: "building.fill", rating: 4.6)
    ]
    
    var body: some View {
        NavigationStack{
            VStack(spacing: 0) {
                // Header
                HStack {
                    Text("Durak Seçimi")
                        .font(.title2)
                        .fontWeight(.bold)
                    Spacer()
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title2)
                            .foregroundColor(.gray)
                    }
                }//hstack
                .padding()
                .background(
                    LinearGradient(
                        colors: [
                            Color.primaryTurquoise.opacity(0.1),
                            Color.teal400.opacity(0.05)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                
                Divider()
                
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(touristPlaces) { place in
                            StopsViewListItem(
                                placeName: place.name,
                                placeCategory: place.category,
                                rating: place.rating,
                                placeImage: place.icon,
                                isSelected: Binding(
                                    get: { selectedStops.contains(place.id) },
                                    set: { isSelected in
                                        if isSelected {
                                            selectedStops.insert(place.id)
                                        } else {
                                            selectedStops.remove(place.id)
                                        }
                                    }
                                )
                            )
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 16)
                    .padding(.bottom, 100)
                }//scrollview
                
                Spacer()
                
                
                VStack {
                    Divider()
                    
                    Button {
                                navigateToStopsView = true
                    } label: {
                        NavigationLinkDesign(
                            linkText: "Rotayı Oluştur (\(selectedStops.count) durak)",
                            linkGradientColors: [
                                Color(hex: "FF8C6B"),
                                Color(hex: "E6684A"),
                                Color(hex: "B34428")
                            ],
                            gradientStartPoint: .leading,
                            gradientEndPoint: .trailing
                        )
                    }//button
                    .padding(.horizontal)
                    .padding(.vertical, 12)
                }//vstack
            }//vstack
            .ignoresSafeArea(edges: .bottom)
            .background(
                LinearGradient(
                    colors: [
                        Color.primaryTurquoise.opacity(0.1),
                        Color.teal400.opacity(0.05)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
        }//navigationstack
    }
}

struct TouristPlace: Identifiable {
    let id: String
    let name: String
    let category: String
    let icon: String
    let rating: Double
}

