import SwiftUI
import ComposableArchitecture

@main
struct TCA_TodoListApp: App {
    
    var body: some Scene {
        WindowGroup {
            ContentView(
                store: Store(initialState: CountFeature.State()) {
                    CountFeature()
                }
            )
        }
    }
}
