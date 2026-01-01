import SwiftUI

// MARK: - Lesson Picker View
struct LessonPickerView: View {
    @EnvironmentObject var appState: AppState
    let world: World
    let onBack: () -> Void
    
    @State private var selectedLesson: Lesson?
    @State private var showStoryPlayer = false
    
    private var lessonsInWorld: [Lesson] {
        world.includedLessons.compactMap { LessonConfig.lesson(byId: $0) }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Header with back button
            HStack {
                Button(action: onBack) {
                    HStack(spacing: AppTheme.Spacing.sm) {
                        Image(systemName: "chevron.left")
                        Text("Worlds")
                    }
                    .font(AppTheme.Typography.body)
                    .foregroundColor(AppTheme.Colors.primary)
                }
                
                Spacer()
                
                Text("\(world.emoji) \(world.label)")
                    .font(AppTheme.Typography.title)
                    .foregroundColor(AppTheme.Colors.textPrimary)
                
                Spacer()
                
                // Spacer to balance
                Color.clear.frame(width: 80)
            }
            .padding(.horizontal, AppTheme.Spacing.lg)
            .padding(.vertical, AppTheme.Spacing.md)
            
            // Lessons Grid
            ScrollView {
                LazyVGrid(columns: [
                    GridItem(.flexible(), spacing: AppTheme.Spacing.lg),
                    GridItem(.flexible(), spacing: AppTheme.Spacing.lg)
                ], spacing: AppTheme.Spacing.xl) {
                    ForEach(lessonsInWorld) { lesson in
                        LessonCard(
                            lesson: lesson,
                            isCompleted: appState.progress.hasCompletedLesson(lesson.id),
                            onTap: {
                                selectedLesson = lesson
                                showStoryPlayer = true
                            }
                        )
                    }
                }
                .padding(AppTheme.Spacing.xl)
            }
        }
        .fullScreenCover(isPresented: $showStoryPlayer) {
            if let lesson = selectedLesson {
                StoryPlayerView(lesson: lesson)
            }
        }
    }
}

// MARK: - All Lessons View
struct AllLessonsView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedLesson: Lesson?
    @State private var showStoryPlayer = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            Text("All Stories")
                .font(AppTheme.Typography.title)
                .foregroundColor(AppTheme.Colors.textPrimary)
                .padding(.vertical, AppTheme.Spacing.md)
            
            // Lessons grouped by skill tree
            ScrollView {
                VStack(spacing: AppTheme.Spacing.xl) {
                    ForEach(appState.availableTrees) { tree in
                        VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
                            // Tree Header
                            HStack {
                                Text(tree.token.emoji)
                                Text(tree.label)
                                    .font(AppTheme.Typography.title2)
                                    .foregroundColor(AppTheme.Colors.textPrimary)
                            }
                            .padding(.horizontal, AppTheme.Spacing.lg)
                            
                            // Lessons in this tree
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: AppTheme.Spacing.md) {
                                    ForEach(lessonsForTree(tree)) { lesson in
                                        LessonCard(
                                            lesson: lesson,
                                            isCompleted: appState.progress.hasCompletedLesson(lesson.id),
                                            onTap: {
                                                selectedLesson = lesson
                                                showStoryPlayer = true
                                            }
                                        )
                                        .frame(width: 300)
                                    }
                                }
                                .padding(.horizontal, AppTheme.Spacing.lg)
                            }
                        }
                    }
                }
                .padding(.vertical, AppTheme.Spacing.lg)
            }
        }
        .fullScreenCover(isPresented: $showStoryPlayer) {
            if let lesson = selectedLesson {
                StoryPlayerView(lesson: lesson)
            }
        }
    }
    
    private func lessonsForTree(_ tree: SkillTree) -> [Lesson] {
        appState.availableLessons.filter { $0.treeId == tree.id }
    }
}

// MARK: - Lesson Card
struct LessonCard: View {
    let lesson: Lesson
    let isCompleted: Bool
    let onTap: () -> Void
    
    private var treeColor: Color {
        guard let tree = lesson.tree else { return AppTheme.Colors.primary }
        switch tree.token {
        case .glow: return AppTheme.Colors.feelingsTree
        case .leaf: return AppTheme.Colors.friendshipTree
        case .heart: return AppTheme.Colors.kindnessTree
        case .mountain: return AppTheme.Colors.resilienceTree
        case .star: return AppTheme.Colors.imaginationTree
        }
    }
    
    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.md) {
                // Top row with completion badge
                HStack {
                    // Token emoji
                    if let tree = lesson.tree {
                        Text(tree.token.emoji)
                            .font(.system(size: 24))
                    }
                    
                    Spacer()
                    
                    // Completion badge
                    if isCompleted {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(AppTheme.Colors.success)
                            .font(.system(size: 24))
                    }
                }
                
                // Lesson Title
                Text(lesson.title)
                    .font(AppTheme.Typography.headline)
                    .foregroundColor(AppTheme.Colors.textPrimary)
                    .multilineTextAlignment(.leading)
                    .lineLimit(2)
                
                Spacer()
                
                // Duration options
                HStack(spacing: AppTheme.Spacing.sm) {
                    ForEach(lesson.durations, id: \.self) { duration in
                        Text("\(duration) min")
                            .font(AppTheme.Typography.caption)
                            .foregroundColor(.white)
                            .padding(.horizontal, AppTheme.Spacing.sm)
                            .padding(.vertical, AppTheme.Spacing.xs)
                            .background(treeColor.opacity(0.8))
                            .cornerRadius(AppTheme.Radius.small)
                    }
                }
            }
            .frame(height: 140)
            .padding(AppTheme.Spacing.md)
            .background(AppTheme.Colors.cardBackground)
            .cornerRadius(AppTheme.Radius.card)
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.Radius.card)
                    .stroke(isCompleted ? AppTheme.Colors.success.opacity(0.3) : Color.clear, lineWidth: 2)
            )
            .shadow(color: AppTheme.Shadows.card.color, radius: 8, x: 0, y: 4)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    // Safely get a sample world for preview, with a fallback
    let sampleWorld = LessonConfig.worlds[.age4to6]?.first ?? World(
        id: "PREVIEW_WORLD",
        label: "Preview World",
        ageBand: .age4to6,
        includedLessons: [],
        requiredBadges: [],
        requiredLessonCount: 0
    )

    return LessonPickerView(
        world: sampleWorld,
        onBack: {}
    )
    .environmentObject(AppState())
}
