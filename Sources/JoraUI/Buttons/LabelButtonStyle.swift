import SwiftUI

enum LabelButtonStyle {
    case standard
    case brand
    case functional
    case muted
    case destructive

    var font: Font {
        return .body1.regular
    }

    var color: Color {
        switch self {
        case .standard: return .textDefault
        case .brand: return .textBrand
        case .functional: return .textLinkDefault
        case .muted: return .textGray
        case .destructive: return .surfaceErrorDark
        }
    }
}
