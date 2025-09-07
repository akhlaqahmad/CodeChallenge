import SwiftUI

struct RoundedWithShadow: ViewModifier {
    let fillColor: Color
    let strokeColor: Color
    let shadowColor: Color
    let shadowSchemes: [ColorScheme]
    let cornerRadius: CGFloat

    init(fillColor: Color, strokeColor: Color? = nil, shadowColor: Color, shadowSchemes: [ColorScheme] = ColorScheme.allCases, cornerRadius: CGFloat = LayoutSpacing.xs) {
        self.fillColor = fillColor
        if let strokeColor {
            self.strokeColor = strokeColor
        } else {
            self.strokeColor = fillColor
        }
        self.shadowColor = shadowColor
        self.shadowSchemes = shadowSchemes
        self.cornerRadius = cornerRadius
    }

    func body(content: Content) -> some View {
        content
            .modifier(WithShadow(fillColor: fillColor, shadowColor: shadowColor, shadowSchemes: shadowSchemes, cornerRadius: cornerRadius))
            .modifier(Rounded(strokeColor: strokeColor, cornerRadius: cornerRadius))
    }
}

struct WithShadow: ViewModifier {
    @Environment(\.colorScheme) var colorScheme

    let fillColor: Color
    let shadowColor: Color
    let cornerRadius: CGFloat
    let shadowSchemes: [ColorScheme]

    init(fillColor: Color, shadowColor: Color, shadowSchemes: [ColorScheme] = ColorScheme.allCases, cornerRadius: CGFloat = LayoutSpacing.xxs) {
        self.fillColor = fillColor
        self.shadowColor = shadowColor
        self.cornerRadius = cornerRadius
        self.shadowSchemes = shadowSchemes
    }

    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(fillColor)
                    .shadow(color: shadowSchemes.contains(colorScheme) ? shadowColor : Color.clear, radius: cornerRadius, x: 0, y: 4)
            )
    }
}

struct Rounded: ViewModifier {
    private let strokeColor: Color
    private let cornerRadius: CGFloat
    private let lineWidth: CGFloat

    init(strokeColor: Color, cornerRadius: CGFloat = LayoutSpacing.xxs, lineWidth: CGFloat = 1.0) {
        self.strokeColor = strokeColor
        self.cornerRadius = cornerRadius
        self.lineWidth = lineWidth
    }

    func body(content: Content) -> some View {
        content
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .inset(by: lineWidth)
                    .stroke(strokeColor, lineWidth: lineWidth)
            )
    }
}
