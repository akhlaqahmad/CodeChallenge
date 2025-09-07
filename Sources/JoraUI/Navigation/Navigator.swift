import SwiftUI

class Navigator: ObservableObject {
    @Published var path = NavigationPath()
    @Published var rootView: any View = EmptyView()

    init(rootView: any View) {
        DispatchQueue.main.async { [weak self] in
            self?.rootView = rootView
        }
    }

    func push<V>(_ value: V, animated: Bool = true) where V: Hashable {
        withAnimation(animated) { [weak self] in
            guard let self else { return }

            self.path.append(value)
        }
    }

    func pop(animated: Bool = true) {
        withAnimation(animated) { [weak self] in
            guard let self else { return }
            guard self.path.count > 0 else { return }

            self.path.removeLast(1)
        }
    }

    func popToRoot(animated: Bool = true) {
        withAnimation(animated) { [weak self] in
            guard let self else { return }

            self.path.removeLast(self.path.count)
        }
    }

    func replaceTop<V>(_ value: V, animated: Bool = true) where V: Hashable {
        withAnimation(animated) { [weak self] in
            guard let self else { return }

            var newPath = self.path
            if newPath.count > 0 {
                newPath.removeLast(1)
            }

            newPath.append(value)
            self.path = newPath
        }
    }

    func replaceRootView<V>(_ newView: V, animated: Bool = true) where V: View {
        withAnimation(animated) { [weak self] in
            guard let self else { return }

            self.path = NavigationPath()
            self.rootView = newView
        }
    }

    func replaceStack<V>(_ values: [V], animated: Bool = true) where V: Hashable {
        withAnimation(animated) { [weak self] in
            guard let self else { return }

            self.path = NavigationPath(values)
        }
    }

    private func withAnimation(_ animated: Bool, _ action: @escaping () -> Void) {
        DispatchQueue.main.async {
            if animated {
                action()
            } else {
                UIView.setAnimationsEnabled(false)

                action()

                DispatchQueue.main.async {
                    UIView.setAnimationsEnabled(true)
                }
            }
        }
    }
}
