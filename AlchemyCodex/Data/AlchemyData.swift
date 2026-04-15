import Foundation

struct AlchemicalSymbol: Identifiable {
    let id = UUID()
    let name: String
    let symbol: String
    let meaning: String
    let element: String
}

struct AlchemicalElement: Identifiable {
    let id = UUID()
    let name: String
    let symbol: String
    let latinName: String
    let properties: [String]
    let planetaryRuler: String
}

struct AlchemicalProcess: Identifiable {
    let id = UUID()
    let name: String
    let stage: Int
    let description: String
    let color: String
}

enum AlchemyData {
    static let symbols: [AlchemicalSymbol] = [
        AlchemicalSymbol(name: "Fire", symbol: "🜂", meaning: "Transformation, energy, purification", element: "Fire"),
        AlchemicalSymbol(name: "Water", symbol: "🜄", meaning: "Dissolution, emotion, the unconscious", element: "Water"),
        AlchemicalSymbol(name: "Air", symbol: "🜁", meaning: "Intellect, communication, life force", element: "Air"),
        AlchemicalSymbol(name: "Earth", symbol: "🜃", meaning: "Matter, stability, manifestation", element: "Earth"),
        AlchemicalSymbol(name: "Sulfur", symbol: "🜍", meaning: "The soul, volatility, masculine principle", element: "Fire"),
        AlchemicalSymbol(name: "Mercury", symbol: "☿", meaning: "The spirit, fluidity, the mind", element: "Air"),
        AlchemicalSymbol(name: "Salt", symbol: "🜔", meaning: "The body, preservation, crystallization", element: "Earth"),
        AlchemicalSymbol(name: "Gold", symbol: "☉", meaning: "Perfection, solar energy, completion", element: "Fire"),
        AlchemicalSymbol(name: "Silver", symbol: "☽", meaning: "Lunar energy, reflection, purity", element: "Water"),
        AlchemicalSymbol(name: "Iron", symbol: "♂", meaning: "Strength, war, masculine force", element: "Fire"),
        AlchemicalSymbol(name: "Copper", symbol: "♀", meaning: "Venus, love, beauty, feminine principle", element: "Water"),
        AlchemicalSymbol(name: "Lead", symbol: "♄", meaning: "Saturn, matter, the prima materia", element: "Earth"),
        AlchemicalSymbol(name: "Tin", symbol: "♃", meaning: "Jupiter, expansion, abundance", element: "Air"),
        AlchemicalSymbol(name: "Antimony", symbol: "🜫", meaning: "The wild nature, instinct, animality", element: "Earth"),
        AlchemicalSymbol(name: "Aqua Regia", symbol: "🜈", meaning: "Dissolution of gold, the royal water", element: "Water"),
    ]

    static let elements: [AlchemicalElement] = [
        AlchemicalElement(
            name: "Gold",
            symbol: "Au",
            latinName: "Aurum",
            properties: ["Incorruptible", "Noble", "Solar", "Perfection"],
            planetaryRuler: "Sun ☉"
        ),
        AlchemicalElement(
            name: "Silver",
            symbol: "Ag",
            latinName: "Argentum",
            properties: ["Reflective", "Lunar", "Pure", "Feminine"],
            planetaryRuler: "Moon ☽"
        ),
        AlchemicalElement(
            name: "Mercury",
            symbol: "Hg",
            latinName: "Hydrargyrum",
            properties: ["Fluid", "Volatile", "Transformative", "Quicksilver"],
            planetaryRuler: "Mercury ☿"
        ),
        AlchemicalElement(
            name: "Copper",
            symbol: "Cu",
            latinName: "Cuprum",
            properties: ["Conductive", "Venusian", "Beautiful", "Fertile"],
            planetaryRuler: "Venus ♀"
        ),
        AlchemicalElement(
            name: "Iron",
            symbol: "Fe",
            latinName: "Ferrum",
            properties: ["Strong", "Martial", "Magnetic", "Enduring"],
            planetaryRuler: "Mars ♂"
        ),
        AlchemicalElement(
            name: "Tin",
            symbol: "Sn",
            latinName: "Stannum",
            properties: ["Malleable", "Abundant", "Jovial", "Expansive"],
            planetaryRuler: "Jupiter ♃"
        ),
        AlchemicalElement(
            name: "Lead",
            symbol: "Pb",
            latinName: "Plumbum",
            properties: ["Heavy", "Base", "Saturnine", "Prima Materia"],
            planetaryRuler: "Saturn ♄"
        ),
    ]

    static let processes: [AlchemicalProcess] = [
        AlchemicalProcess(name: "Calcination", stage: 1, description: "Burning away the ego and false self through fire. The reduction of matter to ash, destroying what is no longer needed.", color: "red"),
        AlchemicalProcess(name: "Dissolution", stage: 2, description: "Dissolving the ashes in water. Opening to the unconscious, releasing rigid patterns and beliefs.", color: "orange"),
        AlchemicalProcess(name: "Separation", stage: 3, description: "Filtering and isolating elements. Identifying what is authentic versus conditioned.", color: "yellow"),
        AlchemicalProcess(name: "Conjunction", stage: 4, description: "Recombining the purified elements. Uniting opposites — masculine and feminine, sun and moon.", color: "green"),
        AlchemicalProcess(name: "Fermentation", stage: 5, description: "New life emerges from the union. Spiritual inspiration descends into matter, beginning transformation.", color: "blue"),
        AlchemicalProcess(name: "Distillation", stage: 6, description: "Repeated purification and refinement. Rising above material concerns to concentrate the essence.", color: "indigo"),
        AlchemicalProcess(name: "Coagulation", stage: 7, description: "Solidifying the Philosopher's Stone. The perfected self made manifest in the world.", color: "violet"),
    ]
}
