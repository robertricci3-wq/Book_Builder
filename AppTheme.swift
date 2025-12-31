import SwiftUI

// MARK: - Design System for Children's Story App
// Vibrant, friendly, and engaging colors optimized for iPad

struct AppTheme {
    
    // MARK: - Color Palette
    struct Colors {
        // Primary brand colors
        static let primary = Color(hex: "6C5CE7")      // Soft purple
        static let secondary = Color(hex: "00CEC9")   // Teal
        static let accent = Color(hex: "FDCB6E")      // Warm yellow
        
        // Age band colors
        static let age4to6 = Color(hex: "FF7675")     // Coral pink
        static let age6to8 = Color(hex: "74B9FF")     // Sky blue
        static let age8to10 = Color(hex: "55EFC4")    // Mint green
        
        // Skill tree colors
        static let feelingsTree = Color(hex: "FD79A8")   // Pink glow
        static let friendshipTree = Color(hex: "00B894") // Green leaf
        static let kindnessTree = Color(hex: "E17055")   // Warm heart
        static let resilienceTree = Color(hex: "636E72") // Mountain gray
        static let imaginationTree = Color(hex: "A29BFE") // Star purple
        
        // UI colors
        static let background = Color(hex: "F8F9FA")
        static let cardBackground = Color.white
        static let textPrimary = Color(hex: "2D3436")
        static let textSecondary = Color(hex: "636E72")
        static let success = Color(hex: "00B894")
        static let locked = Color(hex: "B2BEC3")
        
        // Gradients
        static let sunriseGradient = LinearGradient(
            colors: [Color(hex: "FFECD2"), Color(hex: "FCB69F")],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        
        static let oceanGradient = LinearGradient(
            colors: [Color(hex: "667EEA"), Color(hex: "764BA2")],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        
        static let forestGradient = LinearGradient(
            colors: [Color(hex: "11998E"), Color(hex: "38EF7D")],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    // MARK: - Typography
    struct Typography {
        static let largeTitle = Font.system(size: 42, weight: .bold, design: .rounded)
        static let title = Font.system(size: 32, weight: .semibold, design: .rounded)
        static let title2 = Font.system(size: 26, weight: .semibold, design: .rounded)
        static let headline = Font.system(size: 22, weight: .medium, design: .rounded)
        static let body = Font.system(size: 18, weight: .regular, design: .rounded)
        static let storyText = Font.system(size: 24, weight: .regular, design: .serif)
        static let caption = Font.system(size: 14, weight: .regular, design: .rounded)
        static let badge = Font.system(size: 16, weight: .semibold, design: .rounded)
    }
    
    // MARK: - Spacing
    struct Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
        static let xxl: CGFloat = 48
    }
    
    // MARK: - Corner Radius
    struct Radius {
        static let small: CGFloat = 8
        static let medium: CGFloat = 16
        static let large: CGFloat = 24
        static let card: CGFloat = 20
    }
    
    // MARK: - Shadows
    struct Shadows {
        static let card = Shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 4)
        static let button = Shadow(color: Color.black.opacity(0.15), radius: 8, x: 0, y: 3)
    }
}

// MARK: - Shadow Helper
struct Shadow {
    let color: Color
    let radius: CGFloat
    let x: CGFloat
    let y: CGFloat
}

// MARK: - Color Extension for Hex
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - View Modifiers
struct CardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(AppTheme.Colors.cardBackground)
            .cornerRadius(AppTheme.Radius.card)
            .shadow(
                color: AppTheme.Shadows.card.color,
                radius: AppTheme.Shadows.card.radius,
                x: AppTheme.Shadows.card.x,
                y: AppTheme.Shadows.card.y
            )
    }
}

struct PrimaryButtonStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(AppTheme.Typography.headline)
            .foregroundColor(.white)
            .padding(.horizontal, AppTheme.Spacing.xl)
            .padding(.vertical, AppTheme.Spacing.md)
            .background(AppTheme.Colors.primary)
            .cornerRadius(AppTheme.Radius.large)
            .shadow(
                color: AppTheme.Shadows.button.color,
                radius: AppTheme.Shadows.button.radius,
                x: AppTheme.Shadows.button.x,
                y: AppTheme.Shadows.button.y
            )
    }
}

extension View {
    func cardStyle() -> some View {
        modifier(CardStyle())
    }
    
    func primaryButtonStyle() -> some View {
        modifier(PrimaryButtonStyle())
    }
}
