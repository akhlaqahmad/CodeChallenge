import Foundation
import SwiftUI

struct SecondaryButtonStyle: DisableableButtonStyle {
    let size: ButtonSize

    init(size: ButtonSize) {
        self.size = size
    }

    let foregroundColor: ButtonColorClosure = { isEnabled, isPressed, _ in
        guard isEnabled else {
            return .buttonDisabledText
        }

        return isPressed ? .buttonOutlineActiveText : .buttonOutlineDefaultText
    }

    let backgroundColor: ButtonColorClosure = { isEnabled, isPressed, _ in
        guard isEnabled else {
            return .buttonDisabled
        }

        return isPressed ? Color.buttonOutlineActiveBackground : Color.surfaceWhite
    }

    let borderColor: ButtonColorClosure? = { isEnabled, isPressed, _ in
        guard isEnabled else {
            return .buttonDisabled
        }

        return isPressed ? .buttonActive : .buttonDefault
    }
}

struct SecondaryButtonStyle_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: LayoutSpacing.s) {
            Button("Secondary Button Large", action: { })
                .buttonStyle(SecondaryButtonStyle(size: .large))

            Button("Secondary Button Large", action: { })
                .disabled(true)
                .buttonStyle(SecondaryButtonStyle(size: .large))

            Button("Secondary Button Regular", action: { })
                .buttonStyle(SecondaryButtonStyle(size: .regular))

            Button("Secondary Button Regular", action: { })
                .disabled(true)
                .buttonStyle(SecondaryButtonStyle(size: .regular))

            Button("Secondary Button Small", action: { })
                .buttonStyle(SecondaryButtonStyle(size: .small))

            Button("Secondary Button Small", action: { })
                .disabled(true)
                .buttonStyle(SecondaryButtonStyle(size: .small))
        }
        .preferredColorScheme(.light)
        .previewLayout(.sizeThatFits)
        .padding(LayoutSpacing.s)
    }
}
