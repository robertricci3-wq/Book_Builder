import SwiftUI

// MARK: - World Map View
struct WorldMapView: View {
    @EnvironmentObject var appState: AppState
    @Binding var selectedWorld: World?
    @State private var animateWorlds = false
    
    var body: some View {
        VStack(spacing: AppTheme.Spacing.lg) {
            // Header
            Text("Choose Your World")
                .font(AppTheme.Typography.title)
                .foregroundColor(AppTheme.Colors.textPrimary)
                .padding(.top, AppTheme.Spacing.lg)
            
            // Progress Summary
            ProgressSummaryBar()
            
            // Worlds Grid
            ScrollView {
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: AppTheme.Spacing.lg),
                                        count: AppTheme.gridColumns(min: 2, max: 4)),
                         spacing: AppTheme.Spacing.xl) {
                    ForEach(Array(appState.availableWorlds.enumerated()), id: \.element.id) { index, world in
                        WorldCard(
                            world: world,
                            isUnlocked: appState.progress.isWorldUnlocked(world.id),
                            completedLessons: countCompletedLessons(for: world),
                            totalLessons: world.includedLessons.count,
                            onTap: {
                                if appState.progress.isWorldUnlocked(world.id) {
                                    selectedWorld = world
                                }
                            }
                        )
                        .offset(y: animateWorlds ? 0 : 30)
                        .opacity(animateWorlds ? 1 : 0)
                        .animation(
                            .spring(response: 0.5, dampingFraction: 0.7)
                                .delay(Double(index) * 0.1),
                            value: animateWorlds
                        )
                    }
                }
                .padding(.horizontal, AppTheme.Spacing.xl)
                .padding(.vertical, AppTheme.Spacing.lg)
            }
            
            // All Lessons Button
            NavigationLink(destination: AllLessonsView()) {
                HStack {
                    Image(systemName: "list.bullet")
                    Text("View All Lessons")
                }
                .font(AppTheme.Typography.headline)
                .foregroundColor(AppTheme.Colors.primary)
                .padding()
                .background(AppTheme.Colors.cardBackground)
                .cornerRadius(AppTheme.Radius.medium)
                .shadow(color: AppTheme.Shadows.card.color, radius: 4, x: 0, y: 2)
            }
            .padding(.bottom, AppTheme.Spacing.lg)
        }
        .onAppear {
            withAnimation {
                animateWorlds = true
            }
        }
    }
    
    private func countCompletedLessons(for world: World) -> Int {
        world.includedLessons.filter { appState.progress.hasCompletedLesson($0) }.count
    }
}

// MARK: - Progress Summary Bar
struct ProgressSummaryBar: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        HStack(spacing: AppTheme.Spacing.xl) {
            // Lessons completed
            ProgressBadge(
                icon: "book.fill",
                count: appState.progress.completedLessons.count,
                label: "Stories",
                color: AppTheme.Colors.primary
            )
            
            // Badges earned
            ProgressBadge(
                icon: "star.fill",
                count: appState.progress.earnedBadges.count,
                label: "Badges",
                color: AppTheme.Colors.accent
            )
            
            // Worlds unlocked
            ProgressBadge(
                icon: "globe",
                count: appState.progress.unlockedWorlds.count,
                label: "Worlds",
                color: AppTheme.Colors.secondary
            )
        }
        .padding(.horizontal, AppTheme.Spacing.xl)
        .padding(.vertical, AppTheme.Spacing.md)
        .background(AppTheme.Colors.cardBackground)
        .cornerRadius(AppTheme.Radius.medium)
        .shadow(color: AppTheme.Shadows.card.color, radius: 4, x: 0, y: 2)
    }
}

struct ProgressBadge: View {
    let icon: String
    let count: Int
    let label: String
    let color: Color
    
    var body: some View {
        HStack(spacing: AppTheme.Spacing.sm) {
            Image(systemName: icon)
                .foregroundColor(color)
                .font(.system(size: 20))
            
            VStack(alignment: .leading, spacing: 2) {
                Text("\(count)")
                    .font(AppTheme.Typography.headline)
                    .foregroundColor(AppTheme.Colors.textPrimary)
                Text(label)
                    .font(AppTheme.Typography.caption)
                    .foregroundColor(AppTheme.Colors.textSecondary)
            }
        }
    }
}

// MARK: - World Card
struct WorldCard: View {
    let world: World
    let isUnlocked: Bool
    let completedLessons: Int
    let totalLessons: Int
    let onTap: () -> Void
    
    private var worldColor: Color {
        switch world.id {
        case let id where id.contains("CALM") || id.contains("BELONGING"): 
            return AppTheme.Colors.age4to6
        case let id where id.contains("FRIENDSHIP") || id.contains("FAIRNESS") || id.contains("INSIGHT"):
            return AppTheme.Colors.age6to8
        default:
            return AppTheme.Colors.age8to10
        }
    }
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: AppTheme.Spacing.md) {
                // World Icon
                ZStack {
                    Circle()
                        .fill(isUnlocked ? worldColor.opacity(0.2) : AppTheme.Colors.locked.opacity(0.2))
                        .frame(width: AppTheme.isIPad ? 140 : 100,
                               height: AppTheme.isIPad ? 140 : 100)

                    Text(world.emoji)
                        .font(.system(size: AppTheme.isIPad ? 70 : 50))
                        .grayscale(isUnlocked ? 0 : 1)

                    if !isUnlocked {
                        Image(systemName: "lock.fill")
                            .font(.system(size: AppTheme.isIPad ? 32 : 24))
                            .foregroundColor(AppTheme.Colors.locked)
                            .offset(x: AppTheme.isIPad ? 42 : 30,
                                   y: AppTheme.isIPad ? 42 : 30)
                    }
                }
                
                // World Name
                Text(world.label)
                    .font(AppTheme.Typography.headline)
                    .foregroundColor(isUnlocked ? AppTheme.Colors.textPrimary : AppTheme.Colors.locked)
                
                // Progress
                if isUnlocked {
                    HStack(spacing: AppTheme.Spacing.xs) {
                        ForEach(0..<totalLessons, id: \.self) { index in
                            Circle()
                                .fill(index < completedLessons ? worldColor : AppTheme.Colors.locked.opacity(0.3))
                                .frame(width: AppTheme.isIPad ? 14 : 10,
                                       height: AppTheme.isIPad ? 14 : 10)
                        }
                    }

                    Text("\(completedLessons)/\(totalLessons) stories")
                        .font(AppTheme.Typography.caption)
                        .foregroundColor(AppTheme.Colors.textSecondary)
                } else {
                    Text("Keep exploring to unlock!")
                        .font(AppTheme.Typography.caption)
                        .foregroundColor(AppTheme.Colors.locked)
                }
            }
            .frame(width: AppTheme.adaptiveCardWidth(200),
                   height: AppTheme.adaptiveCardHeight(240))
            .padding(AppTheme.Spacing.md)
            .background(AppTheme.Colors.cardBackground)
            .cornerRadius(AppTheme.Radius.card)
            .shadow(color: AppTheme.Shadows.card.color, radius: 8, x: 0, y: 4)
            .opacity(isUnlocked ? 1 : 0.7)
        }
        .buttonStyle(.plain)
        .disabled(!isUnlocked)
    }
}

#Preview {
    WorldMapView(selectedWorld: .constant(nil))
        .environmentObject(AppState())
}
