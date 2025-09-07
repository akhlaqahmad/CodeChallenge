import Foundation
import SwiftUI

enum ButtonSize {
    case small
    case regular
    case large

    var height: CGFloat {
        switch self {
        case .small: return LayoutSpacing.l
        case .regular: return LayoutSpacing.xl
        case .large: return LayoutSpacing.xxl
        }
    }

    var spacing: CGFloat { height / 2 }

    var font: Font {
        switch self {
        case .small: return .body2.medium
        case .regular: return .body2.medium
        case .large: return .body1.medium
        }
    }
}

enum ButtonShape {
    case rounded
    case pill
}
