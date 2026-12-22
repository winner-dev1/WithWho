import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            LentOutView()
                .tabItem {
                    Label("Lent out", systemImage: "shippingbox.fill")
                }

            HistoryView()
                .tabItem {
                    Label("History", systemImage: "clock.fill")
                }
        }
        .accentColor(Theme.accent)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(ItemStore(previewItems: SampleData.activeItems + SampleData.returnedItems))
    }
}
