import SwiftUI

// MARK: - Story Player View
struct StoryPlayerView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) private var dismiss
    
    let lesson: Lesson
    
    @State private var story: StoryContent?
    @State private var currentParagraphIndex = 0
    @State private var showCompletion = false
    @State private var textOpacity = 1.0
    
    private var isLastParagraph: Bool {
        guard let story = story else { return false }
        return currentParagraphIndex >= story.paragraphs.count - 1
    }
    
    private var progress: Double {
        guard let story = story, !story.paragraphs.isEmpty else { return 0 }
        return Double(currentParagraphIndex + 1) / Double(story.paragraphs.count)
    }
    
    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [
                    Color(hex: "1A1A2E"),
                    Color(hex: "16213E")
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            if let story = story {
                VStack(spacing: 0) {
                    // Top Bar
                    StoryTopBar(
                        lessonTitle: lesson.title,
                        progress: progress,
                        onClose: { dismiss() }
                    )
                    
                    Spacer()
                    
                    // Story Content
                    VStack(spacing: AppTheme.Spacing.xl) {
                        // Story text
                        Text(story.paragraphs[currentParagraphIndex])
                            .font(AppTheme.Typography.storyText)
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .lineSpacing(8)
                            .padding(.horizontal, AppTheme.Spacing.xxl)
                            .opacity(textOpacity)
                            .animation(.easeInOut(duration: 0.3), value: textOpacity)
                    }
                    .frame(maxWidth: 800)
                    
                    Spacer()
                    
                    // Navigation
                    StoryNavigationBar(
                        canGoBack: currentParagraphIndex > 0,
                        isLastPage: isLastParagraph,
                        onBack: goToPreviousParagraph,
                        onNext: goToNextParagraph,
                        onFinish: finishStory
                    )
                    .padding(.bottom, AppTheme.Spacing.xl)
                }
            } else {
                // Loading
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    .scaleEffect(1.5)
            }
        }
        .onAppear {
            loadStory()
        }
        .fullScreenCover(isPresented: $showCompletion) {
            if let story = story {
                StoryCompletionView(
                    lesson: lesson,
                    story: story,
                    onDone: {
                        dismiss()
                    }
                )
            }
        }
    }
    
    private func loadStory() {
        story = MockStories.getStory(for: lesson.id)
    }
    
    private func goToNextParagraph() {
        guard !isLastParagraph else { return }
        
        withAnimation(.easeOut(duration: 0.15)) {
            textOpacity = 0
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
            currentParagraphIndex += 1
            withAnimation(.easeIn(duration: 0.15)) {
                textOpacity = 1
            }
        }
    }
    
    private func goToPreviousParagraph() {
        guard currentParagraphIndex > 0 else { return }
        
        withAnimation(.easeOut(duration: 0.15)) {
            textOpacity = 0
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
            currentParagraphIndex -= 1
            withAnimation(.easeIn(duration: 0.15)) {
                textOpacity = 1
            }
        }
    }
    
    private func finishStory() {
        showCompletion = true
    }
}

// MARK: - Story Top Bar
struct StoryTopBar: View {
    let lessonTitle: String
    let progress: Double
    let onClose: () -> Void
    
    var body: some View {
        VStack(spacing: AppTheme.Spacing.md) {
            HStack {
                Button(action: onClose) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 28))
                        .foregroundColor(.white.opacity(0.7))
                }
                
                Spacer()
                
                Text(lessonTitle)
                    .font(AppTheme.Typography.headline)
                    .foregroundColor(.white)
                
                Spacer()
                
                // Placeholder for symmetry
                Color.clear.frame(width: 28, height: 28)
            }
            .padding(.horizontal, AppTheme.Spacing.lg)
            .padding(.top, AppTheme.Spacing.md)
            
            // Progress Bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    // Background
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.white.opacity(0.2))
                        .frame(height: 6)
                    
                    // Progress
                    RoundedRectangle(cornerRadius: 4)
                        .fill(
                            LinearGradient(
                                colors: [AppTheme.Colors.accent, AppTheme.Colors.secondary],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: geometry.size.width * progress, height: 6)
                        .animation(.easeInOut(duration: 0.3), value: progress)
                }
            }
            .frame(height: 6)
            .padding(.horizontal, AppTheme.Spacing.lg)
        }
    }
}

// MARK: - Story Navigation Bar
struct StoryNavigationBar: View {
    let canGoBack: Bool
    let isLastPage: Bool
    let onBack: () -> Void
    let onNext: () -> Void
    let onFinish: () -> Void
    
    var body: some View {
        HStack(spacing: AppTheme.Spacing.xxl) {
            // Back Button
            Button(action: onBack) {
                HStack {
                    Image(systemName: "chevron.left")
                    Text("Back")
                }
                .font(AppTheme.Typography.headline)
                .foregroundColor(.white.opacity(canGoBack ? 0.9 : 0.3))
                .padding(.horizontal, AppTheme.Spacing.lg)
                .padding(.vertical, AppTheme.Spacing.md)
                .background(Color.white.opacity(canGoBack ? 0.2 : 0.05))
                .cornerRadius(AppTheme.Radius.medium)
            }
            .disabled(!canGoBack)
            
            // Next / Finish Button
            Button(action: isLastPage ? onFinish : onNext) {
                HStack {
                    Text(isLastPage ? "Finish" : "Next")
                    Image(systemName: isLastPage ? "checkmark.circle.fill" : "chevron.right")
                }
                .font(AppTheme.Typography.headline)
                .foregroundColor(.white)
                .padding(.horizontal, AppTheme.Spacing.xl)
                .padding(.vertical, AppTheme.Spacing.md)
                .background(
                    LinearGradient(
                        colors: isLastPage 
                            ? [AppTheme.Colors.success, AppTheme.Colors.secondary]
                            : [AppTheme.Colors.primary, AppTheme.Colors.secondary],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(AppTheme.Radius.medium)
                .shadow(color: AppTheme.Colors.primary.opacity(0.4), radius: 8, x: 0, y: 4)
            }
        }
    }
}

#Preview {
    // Safely get a sample lesson for preview, with a fallback
    let sampleLesson = LessonConfig.lessons.first ?? Lesson(
        id: "PREVIEW",
        title: "Preview Lesson",
        ageBand: .age4to6,
        treeId: "PREVIEW_TREE",
        durations: [5, 10]
    )

    return StoryPlayerView(lesson: sampleLesson)
        .environmentObject(AppState())
}
