import SwiftUI

extension Font {
    static var heading1: Font { .system(size: .heading1) }

    static var heading2: Font { .system(size: .heading2) }

    static var heading3: Font { .system(size: .heading3) }

    static var body1: Font { .system(size: .body1) }

    static var body2: Font { .system(size: .body2) }

    static var paragraph1: Font { .system(size: .paragraph1) }

    static var paragraph2: Font { .system(size: .paragraph2) }
}

extension Font {
    var light: Font { weight(.light) }     // 300
    var regular: Font { weight(.regular) } // 400
    var medium: Font { weight(.medium) }   // 500
    var bold: Font { weight(.bold) }       // 700
}

extension CGFloat {
    static var heading1: CGFloat { 24 }
    static var heading2: CGFloat { 20 }
    static var heading3: CGFloat { 18 } // remove this after implemented profile photo
    static var body1: CGFloat { 16 }
    static var body2: CGFloat { 14 }
    static var paragraph1: CGFloat { 12 }
    static var paragraph2: CGFloat { 10 }
}
