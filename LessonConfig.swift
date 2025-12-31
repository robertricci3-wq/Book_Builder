import Foundation

// MARK: - Complete Lesson Configuration
// All 30 lessons, badges, worlds, and skill trees

struct LessonConfig {
    
    // MARK: - Skill Trees
    static let trees: [AgeBand: [SkillTree]] = [
        .age4to6: [
            SkillTree(id: "A_T1_FEELINGS_CALM", label: "Feelings & Calm", token: .glow, ageBand: .age4to6),
            SkillTree(id: "A_T2_FRIENDS_SHARING", label: "Friends & Sharing", token: .leaf, ageBand: .age4to6),
            SkillTree(id: "A_T3_KINDNESS_CARING", label: "Kindness & Caring", token: .heart, ageBand: .age4to6),
            SkillTree(id: "A_T4_BRAVE_PATIENT", label: "Brave & Patient", token: .mountain, ageBand: .age4to6),
            SkillTree(id: "A_T5_IMAGINATION_RULES", label: "Imagination & Rules", token: .star, ageBand: .age4to6)
        ],
        .age6to8: [
            SkillTree(id: "B_T1_EMPATHY_FAIRNESS", label: "Empathy & Fairness", token: .leaf, ageBand: .age6to8),
            SkillTree(id: "B_T2_FOCUS_THINKING", label: "Focus & Thinking", token: .glow, ageBand: .age6to8),
            SkillTree(id: "B_T3_RESILIENCE_MASTERY", label: "Resilience & Mastery", token: .mountain, ageBand: .age6to8),
            SkillTree(id: "B_T4_FRIENDSHIP_CHARACTER", label: "Friendship & Character", token: .heart, ageBand: .age6to8)
        ],
        .age8to10: [
            SkillTree(id: "C_T1_BELONGING_LEADERSHIP", label: "Belonging & Leadership", token: .leaf, ageBand: .age8to10),
            SkillTree(id: "C_T2_EMOTION_METACOG", label: "Emotion & Self-Insight", token: .glow, ageBand: .age8to10),
            SkillTree(id: "C_T3_ETHICS_VALUES", label: "Ethics & Values", token: .heart, ageBand: .age8to10),
            SkillTree(id: "C_T4_RESILIENCE_AGENCY", label: "Resilience & Agency", token: .mountain, ageBand: .age8to10)
        ]
    ]
    
    // MARK: - All 30 Lessons
    static let lessons: [Lesson] = [
        // Ages 4-6 (10 lessons)
        Lesson(id: "A1", title: "The Day Feelings Got Names", ageBand: .age4to6, treeId: "A_T1_FEELINGS_CALM", durations: [5, 10, 15]),
        Lesson(id: "A2", title: "The Turn-Taking Game", ageBand: .age4to6, treeId: "A_T2_FRIENDS_SHARING", durations: [5, 10]),
        Lesson(id: "A3", title: "The Pause Button", ageBand: .age4to6, treeId: "A_T1_FEELINGS_CALM", durations: [5, 10]),
        Lesson(id: "A4", title: "Small Acts, Big Kindness", ageBand: .age4to6, treeId: "A_T3_KINDNESS_CARING", durations: [10, 15]),
        Lesson(id: "A5", title: "The Power of Pretend", ageBand: .age4to6, treeId: "A_T5_IMAGINATION_RULES", durations: [10, 15]),
        Lesson(id: "A6", title: "Why Rules Make Games Fun", ageBand: .age4to6, treeId: "A_T5_IMAGINATION_RULES", durations: [10]),
        Lesson(id: "A7", title: "How Friends Play Together", ageBand: .age4to6, treeId: "A_T2_FRIENDS_SHARING", durations: [10]),
        Lesson(id: "A8", title: "Words Are Better Than Hitting", ageBand: .age4to6, treeId: "A_T1_FEELINGS_CALM", durations: [5, 10]),
        Lesson(id: "A9", title: "Waiting Is Hard — But Worth It", ageBand: .age4to6, treeId: "A_T4_BRAVE_PATIENT", durations: [10]),
        Lesson(id: "A10", title: "Trying Something New", ageBand: .age4to6, treeId: "A_T4_BRAVE_PATIENT", durations: [10, 15]),
        
        // Ages 6-8 (10 lessons)
        Lesson(id: "B1", title: "That's Not Fair! (Or Is It?)", ageBand: .age6to8, treeId: "B_T1_EMPATHY_FAIRNESS", durations: [10, 15]),
        Lesson(id: "B2", title: "Being Counted On", ageBand: .age6to8, treeId: "B_T4_FRIENDSHIP_CHARACTER", durations: [10]),
        Lesson(id: "B3", title: "Walking in Someone Else's Shoes", ageBand: .age6to8, treeId: "B_T1_EMPATHY_FAIRNESS", durations: [10, 15]),
        Lesson(id: "B4", title: "The Power of Focus", ageBand: .age6to8, treeId: "B_T2_FOCUS_THINKING", durations: [5, 10]),
        Lesson(id: "B5", title: "Thinking It Through", ageBand: .age6to8, treeId: "B_T2_FOCUS_THINKING", durations: [10, 15]),
        Lesson(id: "B6", title: "Trying Again", ageBand: .age6to8, treeId: "B_T3_RESILIENCE_MASTERY", durations: [10]),
        Lesson(id: "B7", title: "What Makes a Real Friend", ageBand: .age6to8, treeId: "B_T4_FRIENDSHIP_CHARACTER", durations: [10]),
        Lesson(id: "B8", title: "Choosing Right — And Knowing Why", ageBand: .age6to8, treeId: "B_T4_FRIENDSHIP_CHARACTER", durations: [15]),
        Lesson(id: "B9", title: "Making Something New", ageBand: .age6to8, treeId: "B_T3_RESILIENCE_MASTERY", durations: [10, 15]),
        Lesson(id: "B10", title: "Practice Makes Progress", ageBand: .age6to8, treeId: "B_T3_RESILIENCE_MASTERY", durations: [5, 10]),
        
        // Ages 8-10 (10 lessons)
        Lesson(id: "C1", title: "Finding Your Team", ageBand: .age8to10, treeId: "C_T1_BELONGING_LEADERSHIP", durations: [10, 15]),
        Lesson(id: "C2", title: "When People Are Mean", ageBand: .age8to10, treeId: "C_T1_BELONGING_LEADERSHIP", durations: [10, 15]),
        Lesson(id: "C3", title: "Speaking Up", ageBand: .age8to10, treeId: "C_T4_RESILIENCE_AGENCY", durations: [10]),
        Lesson(id: "C4", title: "Handling Big Emotions", ageBand: .age8to10, treeId: "C_T2_EMOTION_METACOG", durations: [5, 10]),
        Lesson(id: "C5", title: "Getting to Know Yourself", ageBand: .age8to10, treeId: "C_T2_EMOTION_METACOG", durations: [10, 15]),
        Lesson(id: "C6", title: "Doing the Right Thing", ageBand: .age8to10, treeId: "C_T3_ETHICS_VALUES", durations: [15]),
        Lesson(id: "C7", title: "Asking Better Questions", ageBand: .age8to10, treeId: "C_T2_EMOTION_METACOG", durations: [10]),
        Lesson(id: "C8", title: "Planning for Tomorrow", ageBand: .age8to10, treeId: "C_T4_RESILIENCE_AGENCY", durations: [10, 15]),
        Lesson(id: "C9", title: "Bouncing Back Stronger", ageBand: .age8to10, treeId: "C_T4_RESILIENCE_AGENCY", durations: [10]),
        Lesson(id: "C10", title: "Becoming You", ageBand: .age8to10, treeId: "C_T2_EMOTION_METACOG", durations: [15])
    ]
    
    // MARK: - Badges (6 per age band)
    static let badges: [AgeBand: [Badge]] = [
        .age4to6: [
            Badge(id: "A_B1_FEELINGS_FINDER", label: "Feelings Finder", ageBand: .age4to6, 
                  eligibleLessons: ["A1", "A3", "A8", "A9", "A10"], bossStoryId: "A_BS1"),
            Badge(id: "A_B2_CALM_STARTER", label: "Calm Starter", ageBand: .age4to6,
                  eligibleLessons: ["A1", "A3", "A8", "A6", "A9"], bossStoryId: "A_BS2"),
            Badge(id: "A_B3_KINDNESS_SPROUT", label: "Kindness Sprout", ageBand: .age4to6,
                  eligibleLessons: ["A4", "A2", "A7", "A1", "A9"], bossStoryId: "A_BS3"),
            Badge(id: "A_B4_SHARING_STAR", label: "Sharing Star", ageBand: .age4to6,
                  eligibleLessons: ["A2", "A7", "A6", "A5", "A4"], bossStoryId: "A_BS4"),
            Badge(id: "A_B5_BRAVE_BEGINNER", label: "Brave Beginner", ageBand: .age4to6,
                  eligibleLessons: ["A10", "A9", "A5", "A6", "A1"], bossStoryId: "A_BS5"),
            Badge(id: "A_B6_IMAGINATION_MAKER", label: "Imagination Maker", ageBand: .age4to6,
                  eligibleLessons: ["A5", "A6", "A2", "A7", "A10"], bossStoryId: "A_BS6")
        ],
        .age6to8: [
            Badge(id: "B_B1_FAIR_PLAY_EXPLORER", label: "Fair Play Explorer", ageBand: .age6to8,
                  eligibleLessons: ["B1", "B3", "B7", "B8", "B2"], bossStoryId: "B_BS1"),
            Badge(id: "B_B2_EMPATHY_BUILDER", label: "Empathy Builder", ageBand: .age6to8,
                  eligibleLessons: ["B3", "B7", "B2", "B1", "B8"], bossStoryId: "B_BS2"),
            Badge(id: "B_B3_FOCUS_FINISHER", label: "Focus Finisher", ageBand: .age6to8,
                  eligibleLessons: ["B4", "B5", "B10", "B6", "B9"], bossStoryId: "B_BS3"),
            Badge(id: "B_B4_PERSISTENCE_PRO", label: "Persistence Pro", ageBand: .age6to8,
                  eligibleLessons: ["B6", "B10", "B5", "B4", "B2"], bossStoryId: "B_BS4"),
            Badge(id: "B_B5_FRIENDSHIP_FIXER", label: "Friendship Fixer", ageBand: .age6to8,
                  eligibleLessons: ["B7", "B2", "B8", "B3", "B1"], bossStoryId: "B_BS5"),
            Badge(id: "B_B6_CREATIVE_MAKER", label: "Creative Maker", ageBand: .age6to8,
                  eligibleLessons: ["B9", "B5", "B10", "B4", "B6"], bossStoryId: "B_BS6")
        ],
        .age8to10: [
            Badge(id: "C_B1_TEAM_CONNECTOR", label: "Team Connector", ageBand: .age8to10,
                  eligibleLessons: ["C1", "C2", "C3", "C9", "C7"], bossStoryId: "C_BS1"),
            Badge(id: "C_B2_EMOTION_NAVIGATOR", label: "Emotion Navigator", ageBand: .age8to10,
                  eligibleLessons: ["C4", "C5", "C9", "C2", "C10"], bossStoryId: "C_BS2"),
            Badge(id: "C_B3_VOICE_FINDER", label: "Voice Finder", ageBand: .age8to10,
                  eligibleLessons: ["C3", "C1", "C2", "C6", "C8"], bossStoryId: "C_BS3"),
            Badge(id: "C_B4_ETHICAL_THINKER", label: "Ethical Thinker", ageBand: .age8to10,
                  eligibleLessons: ["C6", "C2", "C3", "C1", "C8"], bossStoryId: "C_BS4"),
            Badge(id: "C_B5_RESILIENCE_BUILDER", label: "Resilience Builder", ageBand: .age8to10,
                  eligibleLessons: ["C9", "C8", "C3", "C4", "C2"], bossStoryId: "C_BS5"),
            Badge(id: "C_B6_SELF_DISCOVERER", label: "Self-Discoverer", ageBand: .age8to10,
                  eligibleLessons: ["C5", "C10", "C7", "C4", "C8"], bossStoryId: "C_BS6")
        ]
    ]
    
    // MARK: - Worlds (3 per age band)
    static let worlds: [AgeBand: [World]] = [
        .age4to6: [
            World(id: "A_W1_CALM_COVE", label: "Calm Cove", ageBand: .age4to6,
                  includedLessons: ["A1", "A3", "A8", "A9"],
                  requiredBadges: ["A_B1_FEELINGS_FINDER", "A_B2_CALM_STARTER"], requiredLessonCount: 8),
            World(id: "A_W2_FRIENDSHIP_FOREST", label: "Friendship Forest", ageBand: .age4to6,
                  includedLessons: ["A2", "A7", "A4", "A6"],
                  requiredBadges: ["A_B4_SHARING_STAR", "A_B3_KINDNESS_SPROUT"], requiredLessonCount: 8),
            World(id: "A_W3_WONDER_WORKSHOP", label: "Wonder Workshop", ageBand: .age4to6,
                  includedLessons: ["A5", "A6", "A10"],
                  requiredBadges: ["A_B6_IMAGINATION_MAKER", "A_B5_BRAVE_BEGINNER"], requiredLessonCount: 8)
        ],
        .age6to8: [
            World(id: "B_W1_THINKING_CITY", label: "Thinking City", ageBand: .age6to8,
                  includedLessons: ["B4", "B5", "B10"],
                  requiredBadges: ["B_B3_FOCUS_FINISHER", "B_B4_PERSISTENCE_PRO"], requiredLessonCount: 8),
            World(id: "B_W2_FAIRNESS_FIELDS", label: "Fairness Fields", ageBand: .age6to8,
                  includedLessons: ["B1", "B3", "B7"],
                  requiredBadges: ["B_B1_FAIR_PLAY_EXPLORER", "B_B2_EMPATHY_BUILDER"], requiredLessonCount: 8),
            World(id: "B_W3_TRY_AGAIN_TRAIL", label: "Try-Again Trail", ageBand: .age6to8,
                  includedLessons: ["B6", "B9", "B10"],
                  requiredBadges: ["B_B4_PERSISTENCE_PRO", "B_B6_CREATIVE_MAKER"], requiredLessonCount: 8)
        ],
        .age8to10: [
            World(id: "C_W1_BELONGING_BAY", label: "Belonging Bay", ageBand: .age8to10,
                  includedLessons: ["C1", "C2", "C3"],
                  requiredBadges: ["C_B1_TEAM_CONNECTOR", "C_B3_VOICE_FINDER"], requiredLessonCount: 8),
            World(id: "C_W2_INSIGHT_ISLAND", label: "Insight Island", ageBand: .age8to10,
                  includedLessons: ["C4", "C5", "C10"],
                  requiredBadges: ["C_B2_EMOTION_NAVIGATOR", "C_B6_SELF_DISCOVERER"], requiredLessonCount: 8),
            World(id: "C_W3_VALUES_VILLAGE", label: "Values Village", ageBand: .age8to10,
                  includedLessons: ["C6", "C8", "C9"],
                  requiredBadges: ["C_B4_ETHICAL_THINKER", "C_B5_RESILIENCE_BUILDER"], requiredLessonCount: 8)
        ]
    ]
    
    // MARK: - Helper Methods
    static func lesson(byId id: String) -> Lesson? {
        lessons.first { $0.id == id }
    }
    
    static func badge(byId id: String) -> Badge? {
        badges.values.flatMap { $0 }.first { $0.id == id }
    }
    
    static func world(byId id: String) -> World? {
        worlds.values.flatMap { $0 }.first { $0.id == id }
    }
}
