import SwiftUI

struct ContentView: View {
    @StateObject private var navigation = NavigationState()

    var body: some View {
        NavigationStack(path: $navigation.path) {
            HomeView()
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .sessionSetup:
                        SessionSetupView()
                    case .practice(let config):
                        PracticeView(config: config)
                    case .sessionComplete(let result):
                        CompleteView(result: result)
                    }
                }
        }
        .environmentObject(navigation)
    }
}
