import SwiftUI

struct NavigationContainer: View {
    @StateObject private var navigator: Navigator

    init(rootView: any View) {
        self._navigator = StateObject(wrappedValue: Navigator(rootView: rootView))
    }

    var body: some View {
        NavigationStack(path: $navigator.path) {
            AnyView(navigator.rootView)
        }
        .environmentObject(navigator)
    }
}
