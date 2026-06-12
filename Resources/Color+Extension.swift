import SwiftUI

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r, g, b: UInt64
        switch hex.count {
        case 6: (r, g, b) = ((int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        default: (r, g, b) = (1, 1, 0)
        }
        self.init(red: Double(r) / 255, green: Double(g) / 255, blue: Double(b) / 255)
    }
    
    static let appNavy        = Color(hex: "1C3144")
    static let appNavyError   = Color(hex: "253D52")
    static let appNavyMedium  = Color(hex: "314050")
    
    static let appRed         = Color(hex: "E63946")
    static let appRedLight    = Color(hex: "FF8585")
    static let appYellow      = Color(hex: "FDEAB1")
    
    static let appCream       = Color(red: 0.98, green: 0.94, blue: 0.88)
    static let appDarkSurface = Color(white: 0.06)
    static let appDarkVoid    = Color(red: 0.08, green: 0.06, blue: 0.12)
}
