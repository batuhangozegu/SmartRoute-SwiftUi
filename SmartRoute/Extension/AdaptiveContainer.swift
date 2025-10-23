import SwiftUI

struct AdaptiveContainer<Content: View>: View {
    let content: Content
    let iPadMaxWidth: CGFloat
    let iPadPadding: CGFloat
    let iPhonePadding: CGFloat
    let backgroundColor: AnyView
    
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    init(
        iPadMaxWidth: CGFloat = 700,
        iPadPadding: CGFloat = 40,
        iPhonePadding: CGFloat = 20,
        backgroundColor: Color,
        @ViewBuilder content: () -> Content
    ) {
        self.iPadMaxWidth = iPadMaxWidth
        self.iPadPadding = iPadPadding
        self.iPhonePadding = iPhonePadding
        self.backgroundColor = AnyView(backgroundColor)
        self.content = content()
    }
    
    init(
        iPadMaxWidth: CGFloat = 700,
        iPadPadding: CGFloat = 40,
        iPhonePadding: CGFloat = 20,
        gradient: LinearGradient,
        @ViewBuilder content: () -> Content
    ) {
        self.iPadMaxWidth = iPadMaxWidth
        self.iPadPadding = iPadPadding
        self.iPhonePadding = iPhonePadding
        self.backgroundColor = AnyView(gradient)
        self.content = content()
    }
    
    
    var maxWidth: CGFloat {
        horizontalSizeClass == .regular ? iPadMaxWidth : .infinity
    }
    
    var horizontalPadding: CGFloat {
        horizontalSizeClass == .regular ? iPadPadding : iPhonePadding
    }
    
    var body: some View {
        ZStack{
            backgroundColor
                .ignoresSafeArea()
            content
                .frame(maxWidth: maxWidth)
                .padding(.horizontal, horizontalPadding)
        }
    }
}
