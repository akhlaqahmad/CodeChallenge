import SwiftUI

enum BackButtonType {
    case chevron
    case close
    case arrowLeft

    var iconName: String {
        switch self {
        case .chevron: return "iconChevronleft"
        case .close: return "iconClose"
        case .arrowLeft: return "iconArrowleft"
        }
    }

    var buttonName: String {
        switch self {
        case .chevron: return "idBackButton"
        case .close: return "idCloseButton"
        case .arrowLeft: return "idArrowLeft"
        }
    }
}

struct WithCustomBackButton: ViewModifier {
    @Environment(\.presentationMode) var presentationMode

    let type: BackButtonType
    let backButtonAction: (() -> Void)?

    private var backButton: some View {
        Button(
            action: {
                if let backButtonAction {
                    backButtonAction()
                } else {
                    presentationMode.wrappedValue.dismiss()
                }
            },
            label: {
                Image(type.iconName)
                    .renderingMode(.template)
                    .aspectRatio(contentMode: .fill)
                    .foregroundColor(Color.iconDefault)
                    .accessibilityIdentifier(type.buttonName)
            }
        )
    }

    func body(content: Content) -> some View {
        content
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) { backButton }
            }
    }
}

extension View {
    func withCustomBackButton(type: BackButtonType = .chevron, backButtonAction: (() -> Void)? = nil) -> some View {
        self.modifier(WithCustomBackButton(type: type, backButtonAction: backButtonAction))
    }
}
