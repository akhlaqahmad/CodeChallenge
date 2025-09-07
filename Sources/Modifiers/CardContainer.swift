import SwiftUI

struct CardContainerView: ViewModifier {
    func body(content: Content) -> some View {
        content
            .frame(maxWidth: .infinity)
            .padding(LayoutSpacing.s)
            .modifier(RoundedWithShadow(fillColor: .surfaceWhite, strokeColor: .surfaceDefault, shadowColor: .linesShadowSmall))
    }
}

extension View {
    func inCardContainer() -> some View {
        self.modifier(CardContainerView())
    }
}
