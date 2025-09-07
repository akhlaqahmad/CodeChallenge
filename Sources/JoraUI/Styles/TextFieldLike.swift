import SwiftUI

struct TextFieldLike: ViewModifier {
    let borderColor: Color
    let backgroundColor: Color
    var verticalPadding: CGFloat
    var horizontalPadding: CGFloat

    func body(content: Content) -> some View {
        content
            .padding(.vertical, verticalPadding)
            .padding(.horizontal, horizontalPadding)
            .overlay(
                RoundedRectangle(cornerRadius: 4)
                    .stroke(borderColor, lineWidth: 1)
            )
            .foregroundColor(Color.textDefault)
            .background(backgroundColor)
    }
}

extension View {
    func withTextFieldBorder(
        borderColor: Color,
        backgroundColor: Color = .surfaceWhite,
        verticalPadding: CGFloat = LayoutSpacing.xs,
        horizontalPadding: CGFloat = LayoutSpacing.s
    ) -> some View {
        self.modifier(
            TextFieldLike(
                borderColor: borderColor,
                backgroundColor: backgroundColor,
                verticalPadding: verticalPadding,
                horizontalPadding: horizontalPadding
            )
        )
    }
}
