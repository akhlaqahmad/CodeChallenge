import Foundation
import SwiftUI

struct LabelButton: View {
    @Environment(\.isEnabled) private var isEnabled: Bool

    let style: LabelButtonStyle
    let title: String
    let font: Font?
    let action: () -> Void

    init(style: LabelButtonStyle, title: String, font: Font? = nil, action: @escaping () -> Void) {
        self.style = style
        self.title = title
        self.font = font
        self.action = action
    }

    @State private var pressed = false

    var body: some View {
        HStack {
            Text(title)
                .font(font ?? style.font)
                .foregroundColor(isEnabled ? style.color : style.color.disabled)
                .if(pressed) { text in
                    text.underline()
                }
        }
        .frame(minHeight: LayoutSpacing.m)
        .onLongPressGesture(minimumDuration: .infinity, maximumDistance: .infinity, perform: { action() }, onPressingChanged: { pressing in
            self.pressed = pressing
            if !pressing {
                action()
            }
        })
    }
}

struct LabelButton_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: LayoutSpacing.s) {
            LabelButton(style: .standard, title: "Label Button Standard", action: {})

            LabelButton(style: .standard, title: "Label Button Standard", action: {})
                .disabled(true)

            LabelButton(style: .brand, title: "Label Button Brand", action: {})

            LabelButton(style: .brand, title: "Label Button Brand", action: {})
                .disabled(true)

            LabelButton(style: .functional, title: "Label Button Functional", action: {})

            LabelButton(style: .functional, title: "Label Button Functional", action: {})
                .disabled(true)

            LabelButton(style: .muted, title: "Label Button Muted", action: {})

            LabelButton(style: .muted, title: "Label Button Muted", action: {})
                .disabled(true)

            LabelButton(style: .destructive, title: "Label Button Destructive", action: {})

            LabelButton(style: .destructive, title: "Label Button Destructive", action: {})
                .disabled(true)
        }
        .preferredColorScheme(.light)
        .previewLayout(.sizeThatFits)
        .padding(LayoutSpacing.s)
    }
}
