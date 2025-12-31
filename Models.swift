import Foundation

// MARK: - Age Band
enum AgeBand: String, Codable, CaseIterable, Identifiable {
    case age4to6 = "A_4_6"
    case age6to8 = "B_6_8"
    case age8to10 = "C_8_10"
    
    var id: String { rawValue }
    
    var displayName: String {
        switch self {
        case .age4to6: return "Ages 4-6"
        case .age6to8: return "Ages 6-8"
        case .age8to10: return "Ages 8-10"
        }
    }
    
    var themeDescription: String {
        switch self {
        case .age4to6: return "Foundations of Feelings, Play & Self"
        case .age6to8: return "Skills, Fairness & Confidence"
        case .age8to10: return "Identity, Independence & Inner Strength"
        }
    }
    
    var emoji: String {
        switch self {
        case .age4to6: return "🌱"
        case .age6to8: return "🌿"
        case .age8to10: return "🌳"
        }
    }
}

// MARK: - Token Type
enum TokenType: String, Codable {
    case glow = "GLOW"
    case leaf = "LEAF"
    case heart = "HEART"
    case mountain = "MOUNTAIN"
    case star = "STAR"
    
    var emoji: String {
        switch self {
        case .glow: return "✨"
        case .leaf: return "🍃"
        case .heart: return "💛"
        case .mountain: return "⛰️"
        case .star: return "⭐"
        }
    }
}

// MARK: - Skill Tree
struct SkillTree: Identifiable, Codable {
    let id: String
    let label: String
    let token: TokenType
    let ageBand: AgeBand
    
    var lessonIds: [String] {
        LessonConfig.lessons
            .filter { $0.treeId == id }
            .map { $0.id }
    }
}

// MARK: - Lesson
struct Lesson: Identifiable, Codable {
    let id: String
    let title: String
    let ageBand: AgeBand
    let treeId: String
    let durations: [Int]
    
    var tree: SkillTree? {
        LessonConfig.trees[ageBand]?.first { $0.id == treeId }
    }
}

// MARK: - Badge
struct Badge: Identifiable, Codable {
    let id: String
    let label: String
    let ageBand: AgeBand
    let eligibleLessons: [String]
    let bossStoryId: String
    
    var requiredCompletions: Int { 3 } // 3-of-5 rule
}

// MARK: - World
struct World: Identifiable, Codable, Equatable {
    let id: String
    let label: String
    let ageBand: AgeBand
    let includedLessons: [String]
    let requiredBadges: [String]
    let requiredLessonCount: Int
    
    var emoji: String {
        switch id {
        case let id where id.contains("CALM"): return "🌊"
        case let id where id.contains("FRIENDSHIP") || id.contains("FAIRNESS"): return "🌲"
        case let id where id.contains("WONDER") || id.contains("THINKING"): return "🏙️"
        case let id where id.contains("TRY"): return "🏔️"
        case let id where id.contains("BELONGING"): return "🏖️"
        case let id where id.contains("INSIGHT"): return "🏝️"
        case let id where id.contains("VALUES"): return "🏘️"
        default: return "🗺️"
        }
    }
}

// MARK: - Story Duration
enum StoryDuration: Int, CaseIterable {
    case short = 5
    case medium = 10
    case long = 15
    
    var displayName: String {
        "\(rawValue) min"
    }
    
    var description: String {
        switch self {
        case .short: return "Quick & Calm"
        case .medium: return "Story Time"
        case .long: return "Adventure"
        }
    }
}

// MARK: - Story Content
struct StoryContent: Identifiable {
    let id: String
    let lessonId: String
    let duration: StoryDuration
    let title: String
    let paragraphs: [String]
    let reflectionPrompt: String
    let affirmation: String
}

// MARK: - User Progress
struct UserProgress: Codable {
    var selectedAgeBand: AgeBand?
    var completedLessons: Set<String> = []
    var earnedBadges: Set<String> = []
    var unlockedWorlds: Set<String> = []
    var tokens: [TokenType: Int] = [:]
    var lessonCompletionDates: [String: Date] = [:]
    
    mutating func completeLesson(_ lessonId: String, token: TokenType) {
        completedLessons.insert(lessonId)
        tokens[token, default: 0] += 1
        lessonCompletionDates[lessonId] = Date()
    }
    
    func hasCompletedLesson(_ lessonId: String) -> Bool {
        completedLessons.contains(lessonId)
    }
    
    func lessonCountForBadge(_ badge: Badge) -> Int {
        badge.eligibleLessons.filter { completedLessons.contains($0) }.count
    }
    
    func isBadgeEarned(_ badgeId: String) -> Bool {
        earnedBadges.contains(badgeId)
    }
    
    func isWorldUnlocked(_ worldId: String) -> Bool {
        unlockedWorlds.contains(worldId)
    }
}

// MARK: - Completion Affirmation
struct CompletionAffirmation {
    let ageBand: AgeBand
    let options: [String]
    
    static let affirmations: [AgeBand: [String]] = [
        .age4to6: ["I felt it", "I learned it", "I can try"],
        .age6to8: ["I get it", "I'd try that", "That was tricky"],
        .age8to10: ["That mattered", "I'd choose that", "I learned something"]
    ]
}
