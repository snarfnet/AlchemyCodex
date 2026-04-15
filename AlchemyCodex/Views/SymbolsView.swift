import SwiftUI

struct SymbolsView: View {
    @State private var selectedSymbol: AlchemicalSymbol?

    var body: some View {
        NavigationStack {
            ZStack {
                AlchemyTheme.backgroundGradient.ignoresSafeArea()
                ScrollView {
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                        ForEach(AlchemyData.symbols) { symbol in
                            Button {
                                selectedSymbol = symbol
                            } label: {
                                VStack(spacing: 10) {
                                    Text(symbol.symbol)
                                        .font(.system(size: 48))
                                    Text(symbol.name)
                                        .font(.headline)
                                        .foregroundColor(AlchemyTheme.copper)
                                    Text(symbol.element)
                                        .font(.caption)
                                        .foregroundColor(AlchemyTheme.bronze)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 20)
                                .background(AlchemyTheme.cardBackground())
                            }
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Symbols")
            .navigationBarTitleDisplayMode(.large)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .sheet(item: $selectedSymbol) { symbol in
                SymbolDetailSheet(symbol: symbol)
            }
        }
    }
}

struct SymbolDetailSheet: View {
    let symbol: AlchemicalSymbol
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            AlchemyTheme.backgroundGradient.ignoresSafeArea()
            VStack(spacing: 24) {
                Text(symbol.symbol)
                    .font(.system(size: 96))
                    .padding(.top, 40)
                Text(symbol.name)
                    .font(.largeTitle.bold())
                    .foregroundColor(AlchemyTheme.copper)
                Divider().background(AlchemyTheme.darkCopper)
                VStack(alignment: .leading, spacing: 12) {
                    Label("Element: \(symbol.element)", systemImage: "flame")
                        .foregroundColor(AlchemyTheme.bronze)
                    Text(symbol.meaning)
                        .foregroundColor(AlchemyTheme.cream)
                        .multilineTextAlignment(.leading)
                }
                .padding()
                .background(AlchemyTheme.cardBackground())
                .padding(.horizontal)
                Spacer()
                Button("Close") { dismiss() }
                    .foregroundColor(AlchemyTheme.copper)
                    .padding(.bottom, 32)
            }
        }
    }
}
