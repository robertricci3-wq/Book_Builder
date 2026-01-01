import SwiftUI

// MARK: - Badge Unlock View
struct BadgeUnlockView: View {
    let badge: Badge
    let onDismiss: () -> Void
    
    @State private var showBadge = false
    @State private var showDetails = false
    @State private var glowOpacity = 0.0
    
    private var badgeColor: Color {
        switch badge.ageBand {
        case .age4to6: return AppTheme.Colors.age4to6
        case .age6to8: return AppTheme.Colors.age6to8
        case .age8to10: return AppTheme.Colors.age8to10
        }
    }
    
    private var badgeEmoji: String {
        switch badge.id {
        case let id where id.contains("FEELINGS") || id.contains("EMOTION"): return "💖"
        case let id where id.contains("CALM"): return "🌊"
        case let id where id.contains("KINDNESS"): return "💛"
        case let id where id.contains("SHARING") || id.contains("FRIENDSHIP"): return "🤝"
        case let id where id.contains("BRAVE") || id.contains("RESILIENCE"): return "🦁"
        case let id where id.contains("IMAGINATION") || id.contains("CREATIVE"): return "🎨"
        case let id where id.contains("FAIR") || id.contains("EMPATHY"): return "⚖️"
        case let id where id.contains("FOCUS"): return "🎯"
        case let id where id.contains("PERSISTENCE"): return "⛰️"
        case let id where id.contains("TEAM") || id.contains("BELONGING"): return "🏆"
        case let id where id.contains("VOICE"): return "📢"
        case let id where id.contains("ETHICAL"): return "⭐"
        case let id where id.contains("SELF") || id.contains("DISCOVERER"): return "🔮"
        default: return "🏅"
        }
    }
    
    var body: some View {
        ZStack {
            // Dark background
            Color.black.opacity(0.9)
                .ignoresSafeArea()
            
            // Glow effect
            Circle()
                .fill(
                    RadialGradient(
                        colors: [badgeColor.opacity(0.6), badgeColor.opacity(0), Color.clear],
                        center: .center,
                        startRadius: AppTheme.isIPad ? 70 : 50,
                        endRadius: AppTheme.isIPad ? 400 : 300
                    )
                )
                .frame(width: AppTheme.isIPad ? 800 : 600,
                       height: AppTheme.isIPad ? 800 : 600)
                .opacity(glowOpacity)
            
            VStack(spacing: AppTheme.Spacing.xl) {
                Spacer()
                
                // Badge
                ZStack {
                    // Outer ring
                    Circle()
                        .stroke(badgeColor, lineWidth: AppTheme.isIPad ? 8 : 6)
                        .frame(width: AppTheme.isIPad ? 260 : 200,
                               height: AppTheme.isIPad ? 260 : 200)
                        .scaleEffect(showBadge ? 1 : 0.5)
                        .opacity(showBadge ? 1 : 0)

                    // Inner fill
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [badgeColor.opacity(0.3), badgeColor.opacity(0.1)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: AppTheme.isIPad ? 240 : 180,
                               height: AppTheme.isIPad ? 240 : 180)
                        .scaleEffect(showBadge ? 1 : 0.5)
                        .opacity(showBadge ? 1 : 0)

                    // Badge emoji
                    Text(badgeEmoji)
                        .font(.system(size: AppTheme.isIPad ? 100 : 80))
                        .scaleEffect(showBadge ? 1 : 0.3)
                        .opacity(showBadge ? 1 : 0)
                }
                
                // Title
                VStack(spacing: AppTheme.Spacing.md) {
                    Text("NEW BADGE!")
                        .font(AppTheme.Typography.headline)
                        .foregroundColor(badgeColor)
                        .opacity(showDetails ? 1 : 0)
                    
                    Text(badge.label)
                        .font(AppTheme.Typography.largeTitle)
                        .foregroundColor(.white)
                        .opacity(showDetails ? 1 : 0)
                    
                    Text("You completed 3 related stories!")
                        .font(AppTheme.Typography.body)
                        .foregroundColor(.white.opacity(0.7))
                        .opacity(showDetails ? 1 : 0)
                }
                
                Spacer()
                
                // Dismiss button
                Button(action: onDismiss) {
                    Text("Awesome!")
                        .font(AppTheme.Typography.headline)
                        .foregroundColor(.white)
                        .padding(.horizontal, AppTheme.Spacing.xxl)
                        .padding(.vertical, AppTheme.Spacing.md)
                        .background(badgeColor)
                        .cornerRadius(AppTheme.Radius.large)
                }
                .opacity(showDetails ? 1 : 0)
                .padding(.bottom, AppTheme.Spacing.xxl)
            }
        }
        .onAppear {
            animateBadgeUnlock()
        }
    }
    
    private func animateBadgeUnlock() {
        // Glow appears
        withAnimation(.easeIn(duration: 0.5)) {
            glowOpacity = 1.0
        }
        
        // Badge scales in
        withAnimation(.spring(response: 0.6, dampingFraction: 0.6).delay(0.3)) {
            showBadge = true
        }
        
        // Details fade in
        withAnimation(.easeInOut(duration: 0.4).delay(0.8)) {
            showDetails = true
        }
        
        // Glow pulses
        withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true).delay(1)) {
            glowOpacity = 0.6
        }
    }
}

#Preview {
    BadgeUnlockView(
        badge: LessonConfig.badges[.age4to6]!.first!,
        onDismiss: {}
    )
}
