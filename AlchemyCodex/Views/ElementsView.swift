import SwiftUI

struct ElementsView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                AlchemyTheme.backgroundGradient.ignoresSafeArea()
                List(AlchemyData.elements) { element in
                    ElementRow(element: element)
                        .listRowBackground(AlchemyTheme.surface)
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Elements")
            .navigationBarTitleDisplayMode(.large)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }
}

struct ElementRow: View {
    let element: AlchemicalElement

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(element.symbol)
                    .font(.title.bold())
                    .foregroundColor(AlchemyTheme.copper)
                    .frame(width: 50)
                VStack(alignment: .leading) {
                    Text(element.name)
                        .font(.headline)
                        .foregroundColor(AlchemyTheme.cream)
                    Text(element.latinName)
                        .font(.caption)
                        .italic()
                        .foregroundColor(AlchemyTheme.bronze)
                }
                Spacer()
                Text(element.planetaryRuler)
                    .font(.caption)
                    .foregroundColor(AlchemyTheme.copper)
            }
            FlowLayout(tags: element.properties, color: AlchemyTheme.darkCopper, textColor: AlchemyTheme.cream)
        }
        .padding(.vertical, 6)
    }
}

struct FlowLayout: View {
    let tags: [String]
    let color: Color
    let textColor: Color

    var body: some View {
        HStack(spacing: 6) {
            ForEach(tags, id: \.self) { tag in
                Text(tag)
                    .font(.caption2)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(color.opacity(0.5))
                    .foregroundColor(textColor)
                    .cornerRadius(8)
            }
        }
    }
}
