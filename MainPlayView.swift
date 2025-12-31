import SwiftUI

// MARK: - Main Play View (After Age Selection)
@available(iOS 17.0, *)
struct MainPlayView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedWorld: World?
    @State private var showWorldMap = true
    
    @available(iOS 17.0, *)
    var body: some View {
            ZStack {
                // Background
                AppTheme.Colors.background
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Top Navigation Bar
                    TopNavigationBar(
                        ageBand: appState.selectedAgeBand ?? .age4to6,
                        onParentTap: {
                            appState.showParentDashboard = true
                        },
                        onProfileTap: {
                            appState.resetProgress()
                        }
                    )
                    
                    if showWorldMap {
                        // World Map View
                        WorldMapView(selectedWorld: $selectedWorld)
                            .transition(.opacity)
                    } else if let world = selectedWorld {
                        // Lesson Picker for selected world
                        LessonPickerView(world: world, onBack: {
                            withAnimation {
                                showWorldMap = true
                                selectedWorld = nil
                            }
                        })
                        .transition(.move(edge: .trailing))
                    }
                }
            }
            .onChange(of: selectedWorld) { _, newValue in
                if newValue != nil {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                        showWorldMap = false
                    }
                }
            }
    }; else {
            // Fallback on earlier versions
        };if #available(iOS 17.0, *) {
            ZStack {
                // Background
                AppTheme.Colors.background
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Top Navigation Bar
                    TopNavigationBar(
                        ageBand: appState.selectedAgeBand ?? .age4to6,
                        onParentTap: {
                            appState.showParentDashboard = true
                        },
                        onProfileTap: {
                            appState.resetProgress()
                        }
                    )
                    
                    if showWorldMap {
                        // World Map View
                        WorldMapView(selectedWorld: $selectedWorld)
                            .transition(.opacity)
                    } else if let world = selectedWorld {
                        // Lesson Picker for selected world
                        LessonPickerView(world: world, onBack: {
                            withAnimation {
                                showWorldMap = true
                                selectedWorld = nil
                            }
                        })
                        .transition(.move(edge: .trailing))
                    }
                }
            }
            .onChange(of: selectedWorld) { _, newValue in
                if newValue != nil {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                        showWorldMap = false
                    }
                }
            }
        } else {
            // Fallback on earlier versions
        }
    }
}

// MARK: - Top Navigation Bar
struct TopNavigationBar: View {
    let ageBand: AgeBand
    let onParentTap: () -> Void
    let onProfileTap: () -> Void
    
    var body: some View {
        HStack {
            // Profile / Change Age
            Button(action: onProfileTap) {
                HStack(spacing: AppTheme.Spacing.sm) {
                    Text(ageBand.emoji)
                        .font(.system(size: 28))
                    Text(ageBand.displayName)
                        .font(AppTheme.Typography.headline)
                        .foregroundColor(AppTheme.Colors.textPrimary)
                }
                .padding(.horizontal, AppTheme.Spacing.md)
                .padding(.vertical, AppTheme.Spacing.sm)
                .background(AppTheme.Colors.cardBackground)
                .cornerRadius(AppTheme.Radius.medium)
                .shadow(color: AppTheme.Shadows.card.color, radius: 4, x: 0, y: 2)
            }
            
            Spacer()
            
            Text("✨ Story Time ✨")
                .font(AppTheme.Typography.title)
                .foregroundColor(AppTheme.Colors.textPrimary)
            
            Spacer()
            
            // Parent Dashboard Button
            Button(action: onParentTap) {
                HStack(spacing: AppTheme.Spacing.sm) {
                    Image(systemName: "person.2.fill")
                    Text("Parents")
                }
                .font(AppTheme.Typography.body)
                .foregroundColor(AppTheme.Colors.textSecondary)
                .padding(.horizontal, AppTheme.Spacing.md)
                .padding(.vertical, AppTheme.Spacing.sm)
                .background(AppTheme.Colors.cardBackground)
                .cornerRadius(AppTheme.Radius.medium)
                .shadow(color: AppTheme.Shadows.card.color, radius: 4, x: 0, y: 2)
            }
        }
        .padding(.horizontal, AppTheme.Spacing.lg)
        .padding(.vertical, AppTheme.Spacing.md)
        .background(
            AppTheme.Colors.cardBackground
                .shadow(color: AppTheme.Shadows.card.color, radius: 4, x: 0, y: 2)
        )
    }
}

#Preview {
    MainPlayView()
        .environmentObject(AppState())
}
