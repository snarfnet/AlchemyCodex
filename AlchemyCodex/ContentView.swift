import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            SymbolsView()
                .tabItem {
                    Label("Symbols", systemImage: "circle.hexagonpath.fill")
                }
            ElementsView()
                .tabItem {
                    Label("Elements", systemImage: "flame.fill")
                }
            ProcessView()
                .tabItem {
                    Label("Process", systemImage: "arrow.triangle.2.circlepath")
                }
        }
        .accentColor(AlchemyTheme.copper)
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
