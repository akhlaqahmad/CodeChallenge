import Foundation
import SwiftUI

struct PrimaryButtonStyle: DisableableButtonStyle {
    let size: ButtonSize

    init(size: ButtonSize) {
        self.size = size
    }

    let foregroundColor: ButtonColorClosure = { isEnabled, _, _ in
        guard isEnabled else {
            return .buttonDisabledText
        }

        return .buttonSolidDefaultText
    }

    let backgroundColor: ButtonColorClosure = { isEnabled, isPressed, _ in
        guard isEnabled else {
            return .buttonDisabled
        }

        return isPressed ? .buttonActive : .buttonDefault
    }
}

struct PrimaryButtonStyle_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: LayoutSpacing.s) {
            Button("Primary Button Large", action: { })
                .buttonStyle(PrimaryButtonStyle(size: .large))

            Button("Primary Button Large", action: { })
                .disabled(true)
                .buttonStyle(PrimaryButtonStyle(size: .large))

            Button("Primary Button Regular", action: { })
                .buttonStyle(PrimaryButtonStyle(size: .regular))

            Button("Primary Button Regular", action: { })
                .disabled(true)
                .buttonStyle(PrimaryButtonStyle(size: .regular))

            Button("Primary Button Small", action: { })
                .buttonStyle(PrimaryButtonStyle(size: .small))

            Button("Primary Button Small", action: { })
                .disabled(true)
                .buttonStyle(PrimaryButtonStyle(size: .small))
        }
        .previewLayout(.sizeThatFits)
        .padding(LayoutSpacing.s)
        .preferredColorScheme(.light)
    }
}
