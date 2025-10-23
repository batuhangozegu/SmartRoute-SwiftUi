import SwiftUI
import MapKit

struct SelectStopsView: View {
    
    @State var showSheet: Bool = false
    @State var navigateToStopsView: Bool = false
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack {
            Map()
        }//vstack
        .sheet(isPresented: $showSheet) {
            SelectStops(navigateToStopsView: $navigateToStopsView)
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
        .navigationDestination(isPresented: $navigateToStopsView) {
            StopsView()
        }
        .onChange(of: navigateToStopsView) { oldValue, newValue in
            if newValue {
                showSheet = false // ✅ Sheet'i kapat
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                }
                .tint(.black)
            }
            
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showSheet = true
                } label: {
                    Text("Durakları Seç")
                }
            }//toolbaritem
        }//toolbar
    }
}

#Preview {
    NavigationStack {
        SelectStopsView()
    }
}
