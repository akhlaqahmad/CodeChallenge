import Foundation
import SwiftUI

typealias ButtonColorClosure = (_ isEnabled: Bool, _ isPressed: Bool, _ isHighlighted: Bool) -> Color

private struct DisableableButton: View {
    @Environment(\.isEnabled) private var isEnabled: Bool

    let configuration: ButtonStyle.Configuration
    let size: ButtonSize
    let shape: ButtonShape
    let foregroundColor: ButtonColorClosure
    let backgroundColor: ButtonColorClosure
    let borderColor: ButtonColorClosure?
    let isHighlighted: Bool

    private var cornerRadius: CGFloat {
        switch shape {
        case .rounded: return size.height / 2
        case .pill: return LayoutSpacing.xxs
        }
    }

    private var width: CGFloat? {
        switch shape {
        case .rounded: return size.height
        case .pill: return nil
        }
    }

    var body: some View {
        configuration.label
            .font(size.font)
            .foregroundColor(foregroundColor(isEnabled, configuration.isPressed, isHighlighted))
            .padding([.leading, .trailing], size.spacing)
            .frame(width: width, height: size.height, alignment: .center)
            .background(backgroundColor(isEnabled, configuration.isPressed, isHighlighted))
            .cornerRadius(cornerRadius)
            .optional(borderColor, transform: { view, borderColor in
                view.modifier(Rounded(strokeColor: borderColor(isEnabled, configuration.isPressed, isHighlighted), cornerRadius: cornerRadius))
            })
    }
}

protocol DisableableButtonStyle: ButtonStyle {
    var size: ButtonSize { get }
    var shape: ButtonShape { get }
    var foregroundColor: ButtonColorClosure { get }
    var backgroundColor: ButtonColorClosure { get }
    var borderColor: ButtonColorClosure? { get }
    var isHighlighted: Bool { get }
}

extension DisableableButtonStyle {
    var shape: ButtonShape { .pill }
    var borderColor: ButtonColorClosure? { nil }
    var isHighlighted: Bool { false }

    func makeBody(configuration: ButtonStyle.Configuration) -> some View {
        DisableableButton(configuration: configuration,
                          size: size,
                          shape: shape,
                          foregroundColor: foregroundColor,
                          backgroundColor: backgroundColor,
                          borderColor: borderColor,
                          isHighlighted: isHighlighted)
    }
}
