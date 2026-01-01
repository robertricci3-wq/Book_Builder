import SwiftUI

// MARK: - Age Selection View (Landing Screen)
struct AgeSelectionView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedAgeBand: AgeBand?
    @State private var animateCards = false
    
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [
                    Color(hex: "667EEA").opacity(0.3),
                    Color(hex: "764BA2").opacity(0.2),
                    AppTheme.Colors.background
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: AppTheme.Spacing.xl) {
                // Header
                VStack(spacing: AppTheme.Spacing.md) {
                    Text("✨ Story Time ✨")
                        .font(AppTheme.Typography.largeTitle)
                        .foregroundColor(AppTheme.Colors.textPrimary)
                    
                    Text("Choose your age to begin your adventure")
                        .font(AppTheme.Typography.headline)
                        .foregroundColor(AppTheme.Colors.textSecondary)
                }
                .padding(.top, AppTheme.Spacing.xxl)
                
                Spacer()
                
                // Age Band Cards
                HStack(spacing: AppTheme.Spacing.xl) {
                    ForEach(AgeBand.allCases) { ageBand in
                        AgeBandCard(
                            ageBand: ageBand,
                            isSelected: selectedAgeBand == ageBand,
                            onTap: {
                                withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                                    selectedAgeBand = ageBand
                                }
                            }
                        )
                        .offset(y: animateCards ? 0 : 50)
                        .opacity(animateCards ? 1 : 0)
                    }
                }
                .padding(.horizontal, AppTheme.Spacing.xl)
                
                Spacer()
                
                // Start Button
                if let selected = selectedAgeBand {
                    Button(action: {
                        appState.selectAgeBand(selected)
                    }) {
                        HStack(spacing: AppTheme.Spacing.md) {
                            Text("Start My Adventure")
                            Image(systemName: "arrow.right.circle.fill")
                        }
                        .primaryButtonStyle()
                    }
                    .transition(.scale.combined(with: .opacity))
                    .padding(.bottom, AppTheme.Spacing.xxl)
                }
                
                Spacer()
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8).delay(0.2)) {
                animateCards = true
            }
        }
    }
}

// MARK: - Age Band Card
struct AgeBandCard: View {
    let ageBand: AgeBand
    let isSelected: Bool
    let onTap: () -> Void
    
    private var cardColor: Color {
        switch ageBand {
        case .age4to6: return AppTheme.Colors.age4to6
        case .age6to8: return AppTheme.Colors.age6to8
        case .age8to10: return AppTheme.Colors.age8to10
        }
    }
    
    private var characterImage: String {
        switch ageBand {
        case .age4to6: return "🐧"  // Puffin for young ones
        case .age6to8: return "🦊"  // Fox for middle
        case .age8to10: return "🦉" // Owl for older
        }
    }
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: AppTheme.Spacing.lg) {
                // Character emoji
                Text(characterImage)
                    .font(.system(size: AppTheme.isIPad ? 100 : 80))
                    .scaleEffect(isSelected ? 1.1 : 1.0)

                // Age range
                Text(ageBand.displayName)
                    .font(AppTheme.Typography.title)
                    .foregroundColor(AppTheme.Colors.textPrimary)

                // Theme
                Text(ageBand.themeDescription)
                    .font(AppTheme.Typography.body)
                    .foregroundColor(AppTheme.Colors.textSecondary)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .frame(height: AppTheme.isIPad ? 60 : 50)

                // Growth emoji
                Text(ageBand.emoji)
                    .font(.system(size: AppTheme.isIPad ? 40 : 30))
            }
            .frame(width: AppTheme.adaptiveCardWidth(280),
                   height: AppTheme.adaptiveCardHeight(340))
            .padding(AppTheme.Spacing.lg)
            .background(
                RoundedRectangle(cornerRadius: AppTheme.Radius.card)
                    .fill(AppTheme.Colors.cardBackground)
                    .shadow(
                        color: isSelected ? cardColor.opacity(0.4) : AppTheme.Shadows.card.color,
                        radius: isSelected ? 20 : AppTheme.Shadows.card.radius,
                        x: 0,
                        y: isSelected ? 8 : AppTheme.Shadows.card.y
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.Radius.card)
                    .stroke(isSelected ? cardColor : Color.clear, lineWidth: 4)
            )
            .scaleEffect(isSelected ? 1.05 : 1.0)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    AgeSelectionView()
        .environmentObject(AppState())
}
