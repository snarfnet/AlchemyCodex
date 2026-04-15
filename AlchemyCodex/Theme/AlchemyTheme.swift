import SwiftUI

enum AlchemyTheme {
    static let background = Color(red: 0.12, green: 0.07, blue: 0.03)
    static let surface = Color(red: 0.18, green: 0.11, blue: 0.05)
    static let copper = Color(red: 0.80, green: 0.50, blue: 0.20)
    static let bronze = Color(red: 0.69, green: 0.42, blue: 0.19)
    static let darkCopper = Color(red: 0.47, green: 0.27, blue: 0.08)
    static let cream = Color(red: 0.94, green: 0.86, blue: 0.71)
    static let black = Color(red: 0.06, green: 0.04, blue: 0.02)

    static let backgroundGradient = LinearGradient(
        colors: [
            Color(red: 0.12, green: 0.07, blue: 0.03),
            Color(red: 0.25, green: 0.14, blue: 0.06)
        ],
        startPoint: .top,
        endPoint: .bottom
    )

    static func cardBackground() -> some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(Color(red: 0.18, green: 0.11, blue: 0.05))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .strokeBorder(Color(red: 0.47, green: 0.27, blue: 0.08), lineWidth: 1)
            )
    }
}
