import SwiftUI

@main
struct WithWhoApp: App {
    @StateObject private var store = ItemStore()

    init() {
        Theme.configureAppearance()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
                .preferredColorScheme(.light)
        }
    }
}
