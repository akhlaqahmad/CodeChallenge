import SwiftUI

struct AppRootView: View {
    var body: some View {
        NavigationContainer(
            rootView: WorkExperiencesListView()
        )
    }
}

#Preview {
    AppRootView()
}
