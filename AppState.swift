import SwiftUI
import Combine

// MARK: - App State (Observable)
@MainActor
class AppState: ObservableObject {
    
    // MARK: - Published Properties
    @Published var selectedAgeBand: AgeBand? {
        didSet { saveProgress() }
    }
    @Published var progress: UserProgress = UserProgress() {
        didSet { saveProgress() }
    }
    @Published var showParentDashboard: Bool = false
    @Published var currentStory: StoryContent?
    @Published var showBadgeUnlock: Badge?
    
    // MARK: - Computed Properties
    var availableLessons: [Lesson] {
        guard let ageBand = selectedAgeBand else { return [] }
        return LessonConfig.lessons.filter { $0.ageBand == ageBand }
    }
    
    var availableBadges: [Badge] {
        guard let ageBand = selectedAgeBand else { return [] }
        return LessonConfig.badges[ageBand] ?? []
    }
    
    var availableWorlds: [World] {
        guard let ageBand = selectedAgeBand else { return [] }
        return LessonConfig.worlds[ageBand] ?? []
    }
    
    var availableTrees: [SkillTree] {
        guard let ageBand = selectedAgeBand else { return [] }
        return LessonConfig.trees[ageBand] ?? []
    }
    
    // MARK: - Initialization
    init() {
        loadProgress()
    }
    
    // MARK: - Actions
    func selectAgeBand(_ ageBand: AgeBand) {
        selectedAgeBand = ageBand
        progress.selectedAgeBand = ageBand
        
        // Unlock first world automatically
        if let firstWorld = LessonConfig.worlds[ageBand]?.first {
            progress.unlockedWorlds.insert(firstWorld.id)
        }
    }
    
    func completeLesson(_ lesson: Lesson) {
        guard let tree = lesson.tree else { return }
        
        // Award token
        progress.completeLesson(lesson.id, token: tree.token)
        
        // Check for badge unlocks
        checkBadgeUnlocks()
        
        // Check for world unlocks
        checkWorldUnlocks()
    }
    
    func checkBadgeUnlocks() {
        guard let ageBand = selectedAgeBand,
              let badges = LessonConfig.badges[ageBand] else { return }
        
        for badge in badges {
            if !progress.isBadgeEarned(badge.id) {
                let completedCount = progress.lessonCountForBadge(badge)
                if completedCount >= badge.requiredCompletions {
                    progress.earnedBadges.insert(badge.id)
                    showBadgeUnlock = badge
                }
            }
        }
    }
    
    func checkWorldUnlocks() {
        guard let ageBand = selectedAgeBand,
              let worlds = LessonConfig.worlds[ageBand] else { return }
        
        for world in worlds {
            if !progress.isWorldUnlocked(world.id) {
                // Check badge requirement
                let earnedRequiredBadges = world.requiredBadges.filter { 
                    progress.isBadgeEarned($0) 
                }.count
                
                // Check lesson count requirement
                let completedWorldLessons = world.includedLessons.filter {
                    progress.hasCompletedLesson($0)
                }.count
                
                if earnedRequiredBadges >= 2 || completedWorldLessons >= world.requiredLessonCount {
                    progress.unlockedWorlds.insert(world.id)
                }
            }
        }
    }
    
    func resetProgress() {
        selectedAgeBand = nil
        progress = UserProgress()
        UserDefaults.standard.removeObject(forKey: "storyAppProgress")
    }
    
    // MARK: - Persistence
    private func saveProgress() {
        if let encoded = try? JSONEncoder().encode(progress) {
            UserDefaults.standard.set(encoded, forKey: "storyAppProgress")
        }
    }
    
    private func loadProgress() {
        if let data = UserDefaults.standard.data(forKey: "storyAppProgress"),
           let decoded = try? JSONDecoder().decode(UserProgress.self, from: data) {
            progress = decoded
            selectedAgeBand = decoded.selectedAgeBand
        }
    }
}
