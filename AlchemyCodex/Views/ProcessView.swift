import SwiftUI

struct ProcessView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                AlchemyTheme.backgroundGradient.ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 0) {
                        ForEach(AlchemyData.processes) { process in
                            ProcessStageRow(process: process)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Great Work")
            .navigationBarTitleDisplayMode(.large)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }
}

struct ProcessStageRow: View {
    let process: AlchemicalProcess

    var stageColor: Color {
        switch process.color {
        case "red": return .red
        case "orange": return .orange
        case "yellow": return Color(red: 0.9, green: 0.8, blue: 0.1)
        case "green": return .green
        case "blue": return .blue
        case "indigo": return Color(red: 0.3, green: 0.2, blue: 0.8)
        case "violet": return Color(red: 0.6, green: 0.1, blue: 0.8)
        default: return AlchemyTheme.copper
        }
    }

    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            VStack(spacing: 0) {
                Circle()
                    .fill(stageColor)
                    .frame(width: 36, height: 36)
                    .overlay(
                        Text("\(process.stage)")
                            .font(.headline.bold())
                            .foregroundColor(.white)
                    )
                if process.stage < 7 {
                    Rectangle()
                        .fill(AlchemyTheme.darkCopper)
                        .frame(width: 2, height: 60)
                }
            }
            VStack(alignment: .leading, spacing: 6) {
                Text(process.name)
                    .font(.headline)
                    .foregroundColor(stageColor)
                Text(process.description)
                    .font(.subheadline)
                    .foregroundColor(AlchemyTheme.cream.opacity(0.85))
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.bottom, 20)
            Spacer()
        }
    }
}
