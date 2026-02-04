import SwiftUI

struct AppRootView: View {
    @StateObject private var appState = AppState()
    private let deps = Dependencies.makeMock()
    
    var body: some View {
        AppRouterView(deps: deps)
            .environmentObject(appState)
            .task {
                await deps.profileRepo.reset()
                    appState.profile = nil
            }
    }
}
