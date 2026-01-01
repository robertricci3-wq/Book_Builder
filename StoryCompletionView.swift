import SwiftUI

// MARK: - Story Completion View
struct StoryCompletionView: View {
    @EnvironmentObject var appState: AppState
    
    let lesson: Lesson
    let story: StoryContent
    let onDone: () -> Void
    
    @State private var showReflection = true
    @State private var selectedAffirmation: String?
    @State private var animateConfetti = false
    @State private var showBadgeUnlock = false
    @State private var unlockedBadge: Badge?
    
    private var affirmationOptions: [String] {
        CompletionAffirmation.affirmations[lesson.ageBand] ?? ["I felt it", "I learned it", "I can try"]
    }
    
    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [
                    Color(hex: "1A1A2E"),
                    Color(hex: "16213E"),
                    Color(hex: "0F3460")
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            // Confetti overlay
            if animateConfetti {
                ConfettiView()
                    .ignoresSafeArea()
            }
            
            VStack(spacing: AppTheme.Spacing.xl) {
                Spacer()
                
                if showReflection {
                    // Reflection Phase
                    VStack(spacing: AppTheme.Spacing.xl) {
                        Text("🌟")
                            .font(.system(size: 60))
                        
                        Text("Story Complete!")
                            .font(AppTheme.Typography.largeTitle)
                            .foregroundColor(.white)
                        
                        Text(story.reflectionPrompt)
                            .font(AppTheme.Typography.headline)
                            .foregroundColor(.white.opacity(0.9))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, AppTheme.Spacing.xxl)
                        
                        // Affirmation buttons
                        VStack(spacing: AppTheme.Spacing.md) {
                            ForEach(affirmationOptions, id: \.self) { option in
                                AffirmationButton(
                                    text: option,
                                    isSelected: selectedAffirmation == option,
                                    onTap: {
                                        selectAffirmation(option)
                                    }
                                )
                            }
                        }
                        .padding(.top, AppTheme.Spacing.lg)
                    }
                } else {
                    // Celebration Phase
                    VStack(spacing: AppTheme.Spacing.xl) {
                        Text("✨")
                            .font(.system(size: 80))
                            .scaleEffect(animateConfetti ? 1.2 : 1.0)
                            .animation(.spring(response: 0.5, dampingFraction: 0.5).repeatForever(autoreverses: true), value: animateConfetti)
                        
                        Text(story.affirmation)
                            .font(AppTheme.Typography.title)
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                        
                        // Token earned
                        if let tree = lesson.tree {
                            HStack(spacing: AppTheme.Spacing.sm) {
                                Text("You earned:")
                                    .foregroundColor(.white.opacity(0.8))
                                Text(tree.token.emoji)
                                    .font(.system(size: 30))
                                Text(tree.label)
                                    .foregroundColor(.white)
                            }
                            .font(AppTheme.Typography.headline)
                            .padding()
                            .background(Color.white.opacity(0.1))
                            .cornerRadius(AppTheme.Radius.medium)
                        }
                        
                        // Done button
                        Button(action: onDone) {
                            Text("Continue")
                                .primaryButtonStyle()
                        }
                        .padding(.top, AppTheme.Spacing.xl)
                    }
                }
                
                Spacer()
            }
        }
        .fullScreenCover(isPresented: $showBadgeUnlock) {
            if let badge = unlockedBadge {
                BadgeUnlockView(badge: badge) {
                    showBadgeUnlock = false
                }
            }
        }
    }
    
    private func selectAffirmation(_ affirmation: String) {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            selectedAffirmation = affirmation
        }
        
        // Complete the lesson
        appState.completeLesson(lesson)
        
        // Check if a badge was unlocked
        if let newBadge = appState.showBadgeUnlock {
            unlockedBadge = newBadge
            appState.showBadgeUnlock = nil
        }
        
        // Transition to celebration
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            withAnimation(.easeInOut(duration: 0.4)) {
                showReflection = false
                animateConfetti = true
            }
            
            // Show badge unlock if earned
            if unlockedBadge != nil {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                    showBadgeUnlock = true
                }
            }
        }
    }
}

// MARK: - Affirmation Button
struct AffirmationButton: View {
    let text: String
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            Text(text)
                .font(AppTheme.Typography.headline)
                .foregroundColor(isSelected ? .white : .white.opacity(0.9))
                .frame(maxWidth: 300)
                .padding(.vertical, AppTheme.Spacing.md)
                .background(
                    RoundedRectangle(cornerRadius: AppTheme.Radius.medium)
                        .fill(isSelected ? AppTheme.Colors.success : Color.white.opacity(0.15))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: AppTheme.Radius.medium)
                        .stroke(Color.white.opacity(0.3), lineWidth: 1)
                )
                .scaleEffect(isSelected ? 1.05 : 1.0)
        }
    }
}

// MARK: - Confetti View
struct ConfettiView: View {
    @State private var confettiPieces: [ConfettiPiece] = []
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                ForEach(confettiPieces) { piece in
                    Text(piece.emoji)
                        .font(.system(size: piece.size))
                        .position(piece.position)
                        .opacity(piece.opacity)
                }
            }
            .onAppear {
                createConfetti(in: geometry.size)
            }
        }
    }
    
    private func createConfetti(in size: CGSize) {
        let emojis = ["🌟", "⭐", "✨", "💫", "🎉", "🎊", "💛", "💚", "💜", "🧡"]

        for i in 0..<30 {
            let piece = ConfettiPiece(
                emoji: emojis.randomElement() ?? "⭐",
                size: CGFloat.random(in: 20...40),
                position: CGPoint(
                    x: CGFloat.random(in: 0...size.width),
                    y: -50
                ),
                opacity: 1.0
            )
            confettiPieces.append(piece)
            
            // Animate falling
            withAnimation(.easeIn(duration: Double.random(in: 2...4)).delay(Double(i) * 0.05)) {
                if let index = confettiPieces.firstIndex(where: { $0.id == piece.id }) {
                    confettiPieces[index].position.y = size.height + 50
                    confettiPieces[index].position.x += CGFloat.random(in: -100...100)
                    confettiPieces[index].opacity = 0.3
                }
            }
        }
    }
}

struct ConfettiPiece: Identifiable {
    let id = UUID()
    let emoji: String
    let size: CGFloat
    var position: CGPoint
    var opacity: Double
}

#Preview {
    // Safely get sample data for preview, with fallbacks
    let sampleLesson = LessonConfig.lessons.first ?? Lesson(
        id: "PREVIEW",
        title: "Preview Lesson",
        ageBand: .age4to6,
        treeId: "PREVIEW_TREE",
        durations: [5, 10]
    )

    let sampleStory = MockStories.age4to6["A1"] ?? StoryContent(
        id: "PREVIEW",
        lessonId: "PREVIEW",
        paragraphs: ["This is a preview story."],
        reflectionPrompt: "What did you learn?",
        affirmation: "Great job!"
    )

    return StoryCompletionView(
        lesson: sampleLesson,
        story: sampleStory,
        onDone: {}
    )
    .environmentObject(AppState())
}
