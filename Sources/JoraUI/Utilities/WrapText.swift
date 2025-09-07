import SwiftUI

struct WrapText: ViewModifier {
    let alignment: TextAlignment

    func body(content: Content) -> some View {
        content
            .multilineTextAlignment(alignment)
            .fixedSize(horizontal: false, vertical: true)
    }}

extension View {
    func wrapText(_ alignment: TextAlignment = .leading) -> some View {
        self.modifier(WrapText(alignment: alignment))
    }
}
