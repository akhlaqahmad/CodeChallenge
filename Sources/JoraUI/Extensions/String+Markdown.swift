import Foundation

extension String {
    func withBoldSubstring(_ substring: String) -> AttributedString {
        var attributedName = AttributedString(self)

        if !substring.isEmpty,
            let range = attributedName.range(of: substring, options: .caseInsensitive) {
            attributedName[range].inlinePresentationIntent = .stronglyEmphasized
        }
        return attributedName
    }
}
