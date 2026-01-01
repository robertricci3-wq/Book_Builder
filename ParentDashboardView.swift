import SwiftUI

// MARK: - Parent Dashboard View
struct ParentDashboardView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedTab: ParentTab = .tonight
    @State private var showParentGate = true
    
    enum ParentTab: String, CaseIterable {
        case tonight = "Tonight"
        case skills = "Skills"
        case badges = "Badges"
        case guides = "Guides"
    }
    
    var body: some View {
        ZStack {
            // Main content
            VStack(spacing: 0) {
                // Header
                ParentDashboardHeader(onBack: {
                    appState.showParentDashboard = false
                })
                
                // Tab Bar
                ParentTabBar(selectedTab: $selectedTab)
                
                // Content
                TabView(selection: $selectedTab) {
                    TonightView()
                        .tag(ParentTab.tonight)
                    
                    SkillsOverviewView()
                        .tag(ParentTab.skills)
                    
                    BadgeLibraryView()
                        .tag(ParentTab.badges)
                    
                    ConversationGuidesView()
                        .tag(ParentTab.guides)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
            }
            .background(AppTheme.Colors.background)
            
            // Parent gate overlay
            if showParentGate {
                ParentGateView(
                    onSuccess: {
                        withAnimation {
                            showParentGate = false
                        }
                    },
                    onCancel: {
                        appState.showParentDashboard = false
                    }
                )
            }
        }
    }
}

// MARK: - Parent Dashboard Header
struct ParentDashboardHeader: View {
    let onBack: () -> Void
    
    var body: some View {
        HStack {
            Button(action: onBack) {
                HStack(spacing: AppTheme.Spacing.sm) {
                    Image(systemName: "chevron.left")
                    Text("Back to Stories")
                }
                .font(AppTheme.Typography.body)
                .foregroundColor(AppTheme.Colors.primary)
            }
            
            Spacer()
            
            Text("Parent Dashboard")
                .font(AppTheme.Typography.title)
                .foregroundColor(AppTheme.Colors.textPrimary)
            
            Spacer()
            
            // Placeholder for balance
            Color.clear.frame(width: 120)
        }
        .padding(.horizontal, AppTheme.Spacing.lg)
        .padding(.vertical, AppTheme.Spacing.md)
        .background(AppTheme.Colors.cardBackground)
        .shadow(color: AppTheme.Shadows.card.color, radius: 4, x: 0, y: 2)
    }
}

// MARK: - Parent Tab Bar
struct ParentTabBar: View {
    @Binding var selectedTab: ParentDashboardView.ParentTab
    
    var body: some View {
        HStack(spacing: AppTheme.Spacing.lg) {
            ForEach(ParentDashboardView.ParentTab.allCases, id: \.self) { tab in
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        selectedTab = tab
                    }
                }) {
                    VStack(spacing: AppTheme.Spacing.xs) {
                        Text(tab.rawValue)
                            .font(AppTheme.Typography.headline)
                            .foregroundColor(selectedTab == tab 
                                             ? AppTheme.Colors.primary 
                                             : AppTheme.Colors.textSecondary)
                        
                        Rectangle()
                            .fill(selectedTab == tab ? AppTheme.Colors.primary : Color.clear)
                            .frame(height: 3)
                            .cornerRadius(1.5)
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
        .padding(.horizontal, AppTheme.Spacing.lg)
        .padding(.top, AppTheme.Spacing.md)
        .background(AppTheme.Colors.cardBackground)
    }
}

// MARK: - Tonight View
struct TonightView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedDuration: StoryDuration = .medium
    @State private var recommendedLesson: Lesson?
    
    var body: some View {
        ScrollView {
            VStack(spacing: AppTheme.Spacing.xl) {
                // Tonight's Story Card
                VStack(alignment: .leading, spacing: AppTheme.Spacing.lg) {
                    Text("Tonight's Story")
                        .font(AppTheme.Typography.title2)
                        .foregroundColor(AppTheme.Colors.textPrimary)
                    
                    if let lesson = recommendedLesson ?? appState.availableLessons.first {
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
                            Text(lesson.title)
                                .font(AppTheme.Typography.headline)
                                .foregroundColor(AppTheme.Colors.textPrimary)
                            
                            if let tree = lesson.tree {
                                HStack {
                                    Text(tree.token.emoji)
                                    Text(tree.label)
                                        .font(AppTheme.Typography.body)
                                        .foregroundColor(AppTheme.Colors.textSecondary)
                                }
                            }
                            
                            // Duration picker
                            HStack(spacing: AppTheme.Spacing.md) {
                                Text("Duration:")
                                    .font(AppTheme.Typography.body)
                                    .foregroundColor(AppTheme.Colors.textSecondary)
                                
                                ForEach(StoryDuration.allCases, id: \.self) { duration in
                                    Button(action: {
                                        selectedDuration = duration
                                    }) {
                                        Text(duration.displayName)
                                            .font(AppTheme.Typography.badge)
                                            .foregroundColor(selectedDuration == duration ? .white : AppTheme.Colors.textSecondary)
                                            .padding(.horizontal, AppTheme.Spacing.md)
                                            .padding(.vertical, AppTheme.Spacing.sm)
                                            .background(
                                                selectedDuration == duration 
                                                    ? AppTheme.Colors.primary 
                                                    : AppTheme.Colors.background
                                            )
                                            .cornerRadius(AppTheme.Radius.small)
                                    }
                                }
                            }
                        }
                        .padding(AppTheme.Spacing.lg)
                        .background(AppTheme.Colors.cardBackground)
                        .cornerRadius(AppTheme.Radius.card)
                        .shadow(color: AppTheme.Shadows.card.color, radius: 8, x: 0, y: 4)
                    }
                }
                
                // Weekly Summary
                VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
                    Text("This Week")
                        .font(AppTheme.Typography.title2)
                        .foregroundColor(AppTheme.Colors.textPrimary)
                    
                    HStack(spacing: AppTheme.Spacing.xl) {
                        WeeklyStatCard(
                            title: "Stories Read",
                            value: "\(appState.progress.completedLessons.count)",
                            icon: "book.fill",
                            color: AppTheme.Colors.primary
                        )
                        
                        WeeklyStatCard(
                            title: "Badges Earned",
                            value: "\(appState.progress.earnedBadges.count)",
                            icon: "star.fill",
                            color: AppTheme.Colors.accent
                        )
                        
                        WeeklyStatCard(
                            title: "Skills Growing",
                            value: "\(appState.availableTrees.count)",
                            icon: "chart.line.uptrend.xyaxis",
                            color: AppTheme.Colors.secondary
                        )
                    }
                }
            }
            .padding(AppTheme.Spacing.xl)
        }
        .onAppear {
            recommendLesson()
        }
    }
    
    private func recommendLesson() {
        // Find a lesson that hasn't been completed yet
        recommendedLesson = appState.availableLessons.first { 
            !appState.progress.hasCompletedLesson($0.id) 
        } ?? appState.availableLessons.first
    }
}

struct WeeklyStatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: AppTheme.Spacing.sm) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundColor(color)
            
            Text(value)
                .font(AppTheme.Typography.title)
                .foregroundColor(AppTheme.Colors.textPrimary)
            
            Text(title)
                .font(AppTheme.Typography.caption)
                .foregroundColor(AppTheme.Colors.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(AppTheme.Spacing.lg)
        .background(AppTheme.Colors.cardBackground)
        .cornerRadius(AppTheme.Radius.card)
        .shadow(color: AppTheme.Shadows.card.color, radius: 4, x: 0, y: 2)
    }
}

// MARK: - Skills Overview View
struct SkillsOverviewView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xl) {
                Text("Skills Your Child Is Building")
                    .font(AppTheme.Typography.title2)
                    .foregroundColor(AppTheme.Colors.textPrimary)
                
                ForEach(appState.availableTrees) { tree in
                    SkillTreeProgressCard(tree: tree)
                }
            }
            .padding(AppTheme.Spacing.xl)
        }
    }
}

struct SkillTreeProgressCard: View {
    @EnvironmentObject var appState: AppState
    let tree: SkillTree
    
    private var completedCount: Int {
        tree.lessonIds.filter { appState.progress.hasCompletedLesson($0) }.count
    }
    
    private var totalCount: Int {
        tree.lessonIds.count
    }
    
    private var progress: Double {
        guard totalCount > 0 else { return 0 }
        return Double(completedCount) / Double(totalCount)
    }
    
    private var treeColor: Color {
        switch tree.token {
        case .glow: return AppTheme.Colors.feelingsTree
        case .leaf: return AppTheme.Colors.friendshipTree
        case .heart: return AppTheme.Colors.kindnessTree
        case .mountain: return AppTheme.Colors.resilienceTree
        case .star: return AppTheme.Colors.imaginationTree
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            HStack {
                Text(tree.token.emoji)
                    .font(.system(size: 28))
                
                Text(tree.label)
                    .font(AppTheme.Typography.headline)
                    .foregroundColor(AppTheme.Colors.textPrimary)
                
                Spacer()
                
                Text("\(completedCount)/\(totalCount)")
                    .font(AppTheme.Typography.body)
                    .foregroundColor(AppTheme.Colors.textSecondary)
            }
            
            // Progress bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(AppTheme.Colors.locked.opacity(0.2))
                        .frame(height: 8)
                    
                    RoundedRectangle(cornerRadius: 4)
                        .fill(treeColor)
                        .frame(width: geometry.size.width * progress, height: 8)
                }
            }
            .frame(height: 8)
        }
        .padding(AppTheme.Spacing.lg)
        .background(AppTheme.Colors.cardBackground)
        .cornerRadius(AppTheme.Radius.card)
        .shadow(color: AppTheme.Shadows.card.color, radius: 4, x: 0, y: 2)
    }
}

// MARK: - Badge Library View
struct BadgeLibraryView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xl) {
                Text("Badge Collection")
                    .font(AppTheme.Typography.title2)
                    .foregroundColor(AppTheme.Colors.textPrimary)
                
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()),
                                        count: AppTheme.gridColumns(min: 3, max: 5)),
                         spacing: AppTheme.Spacing.lg) {
                    ForEach(appState.availableBadges) { badge in
                        BadgeCard(
                            badge: badge,
                            isEarned: appState.progress.isBadgeEarned(badge.id),
                            progress: appState.progress.lessonCountForBadge(badge)
                        )
                    }
                }
            }
            .padding(AppTheme.Spacing.xl)
        }
    }
}

struct BadgeCard: View {
    let badge: Badge
    let isEarned: Bool
    let progress: Int
    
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
        VStack(spacing: AppTheme.Spacing.md) {
            // Badge icon
            ZStack {
                Circle()
                    .fill(isEarned ? AppTheme.Colors.accent.opacity(0.2) : AppTheme.Colors.locked.opacity(0.1))
                    .frame(width: AppTheme.isIPad ? 100 : 80,
                           height: AppTheme.isIPad ? 100 : 80)

                Text(badgeEmoji)
                    .font(.system(size: AppTheme.isIPad ? 50 : 40))
                    .grayscale(isEarned ? 0 : 1)
                    .opacity(isEarned ? 1 : 0.5)

                if isEarned {
                    Circle()
                        .stroke(AppTheme.Colors.accent, lineWidth: 3)
                        .frame(width: AppTheme.isIPad ? 105 : 85,
                               height: AppTheme.isIPad ? 105 : 85)
                }
            }
            
            Text(badge.label)
                .font(AppTheme.Typography.badge)
                .foregroundColor(isEarned ? AppTheme.Colors.textPrimary : AppTheme.Colors.locked)
                .multilineTextAlignment(.center)
            
            if !isEarned {
                Text("\(progress)/3")
                    .font(AppTheme.Typography.caption)
                    .foregroundColor(AppTheme.Colors.textSecondary)
            }
        }
        .padding(AppTheme.Spacing.md)
        .background(AppTheme.Colors.cardBackground)
        .cornerRadius(AppTheme.Radius.medium)
    }
}

// MARK: - Conversation Guides View
struct ConversationGuidesView: View {
    @EnvironmentObject var appState: AppState
    
    private var completedLessons: [Lesson] {
        appState.availableLessons.filter { appState.progress.hasCompletedLesson($0.id) }
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xl) {
                Text("Conversation Guides")
                    .font(AppTheme.Typography.title2)
                    .foregroundColor(AppTheme.Colors.textPrimary)
                
                Text("Use these prompts to continue the learning after story time.")
                    .font(AppTheme.Typography.body)
                    .foregroundColor(AppTheme.Colors.textSecondary)
                
                if completedLessons.isEmpty {
                    VStack(spacing: AppTheme.Spacing.md) {
                        Text("📚")
                            .font(.system(size: 50))
                        Text("Complete a story to unlock conversation guides!")
                            .font(AppTheme.Typography.body)
                            .foregroundColor(AppTheme.Colors.textSecondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(AppTheme.Spacing.xxl)
                } else {
                    ForEach(completedLessons) { lesson in
                        ConversationGuideCard(lesson: lesson)
                    }
                }
            }
            .padding(AppTheme.Spacing.xl)
        }
    }
}

struct ConversationGuideCard: View {
    let lesson: Lesson
    @State private var isExpanded = false
    
    private var guidePrompts: [String] {
        switch lesson.ageBand {
        case .age4to6:
            return [
                "How did the character feel?",
                "Have you ever felt that way?",
                "What helped them feel better?"
            ]
        case .age6to8:
            return [
                "What would you have done differently?",
                "Why do you think that felt unfair/hard?",
                "What could they try next time?"
            ]
        case .age8to10:
            return [
                "Was that a hard choice? Why?",
                "What do you think mattered most?",
                "Does this remind you of anything in your life?"
            ]
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
            Button(action: {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                    isExpanded.toggle()
                }
            }) {
                HStack {
                    if let tree = lesson.tree {
                        Text(tree.token.emoji)
                    }
                    
                    Text(lesson.title)
                        .font(AppTheme.Typography.headline)
                        .foregroundColor(AppTheme.Colors.textPrimary)
                    
                    Spacer()
                    
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .foregroundColor(AppTheme.Colors.textSecondary)
                }
            }
            
            if isExpanded {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.sm) {
                    ForEach(guidePrompts, id: \.self) { prompt in
                        HStack(alignment: .top, spacing: AppTheme.Spacing.sm) {
                            Text("•")
                                .foregroundColor(AppTheme.Colors.primary)
                            Text(prompt)
                                .font(AppTheme.Typography.body)
                                .foregroundColor(AppTheme.Colors.textSecondary)
                        }
                    }
                }
                .padding(.leading, AppTheme.Spacing.lg)
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .padding(AppTheme.Spacing.lg)
        .background(AppTheme.Colors.cardBackground)
        .cornerRadius(AppTheme.Radius.card)
        .shadow(color: AppTheme.Shadows.card.color, radius: 4, x: 0, y: 2)
    }
}

#Preview {
    ParentDashboardView()
        .environmentObject(AppState())
}
