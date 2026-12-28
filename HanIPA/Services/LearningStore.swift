import Foundation
import SwiftUI

/// Lưu trữ tiến độ học tập, từ đã thuộc, câu đã thuộc và câu tự tạo
@MainActor
final class LearningStore: ObservableObject {
    @Published var masteredWordIDs: Set<String> = []
    @Published var masteredSentenceIDs: Set<String> = []
    @Published var savedSentences: [SavedSentence] = []
    @Published var dailyGoalCount: Int = 10
    @Published var todayCompletedCount: Int = 0

    private let wordsKey = "hanipa_mastered_words_v1"
    private let sentencesKey = "hanipa_mastered_sentences_v1"
    private let savedKey = "hanipa_saved_sentences_v1"
    private let todayCountKey = "hanipa_today_count_v1"
    private let todayDateKey = "hanipa_today_date_v1"

    init() {
        load()
    }

    func toggleWordMastered(_ id: String) {
        if masteredWordIDs.contains(id) {
            masteredWordIDs.remove(id)
        } else {
            masteredWordIDs.insert(id)
            incrementTodayProgress()
        }
        save()
    }

    func markWordMastered(_ id: String, mastered: Bool) {
        if mastered {
            if !masteredWordIDs.contains(id) {
                masteredWordIDs.insert(id)
                incrementTodayProgress()
            }
        } else {
            masteredWordIDs.remove(id)
        }
        save()
    }

    func toggleSentenceMastered(_ id: String) {
        if masteredSentenceIDs.contains(id) {
            masteredSentenceIDs.remove(id)
        } else {
            masteredSentenceIDs.insert(id)
            incrementTodayProgress()
        }
        save()
    }

    func markSentenceMastered(_ id: String) {
        if !masteredSentenceIDs.contains(id) {
            masteredSentenceIDs.insert(id)
            incrementTodayProgress()
            save()
        }
    }

    func addSavedSentence(korean: String, vietnamese: String, note: String = "") {
        let trimmed = korean.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let ipa = HangulIPAEngine.toIPA(trimmed)
        let newSentence = SavedSentence(korean: trimmed, ipa: ipa, vietnamese: vietnamese, note: note)
        if !savedSentences.contains(where: { $0.korean == trimmed }) {
            savedSentences.insert(newSentence, at: 0)
            incrementTodayProgress()
            save()
        }
    }

    func removeSavedSentence(at offsets: IndexSet) {
        savedSentences.remove(atOffsets: offsets)
        save()
    }

    func removeSavedSentence(_ sentence: SavedSentence) {
        savedSentences.removeAll { $0.id == sentence.id }
        save()
    }

    var totalVocabCount: Int { KoreanData.vocabulary.count }
    var totalDailySentenceCount: Int { KoreanData.dailySentences.count }

    var overallProgress: Double {
        let total = totalVocabCount + totalDailySentenceCount
        guard total > 0 else { return 0 }
        let done = masteredWordIDs.count + masteredSentenceIDs.count
        return Double(done) / Double(total)
    }

    private func incrementTodayProgress() {
        refreshTodayDateIfNeeded()
        todayCompletedCount += 1
    }

    private func refreshTodayDateIfNeeded() {
        let todayStr = Self.dayFormatter.string(from: Date())
        let storedDate = UserDefaults.standard.string(forKey: todayDateKey)
        if storedDate != todayStr {
            todayCompletedCount = 0
            UserDefaults.standard.set(todayStr, forKey: todayDateKey)
        }
    }

    private func save() {
        let defaults = UserDefaults.standard
        defaults.set(Array(masteredWordIDs), forKey: wordsKey)
        defaults.set(Array(masteredSentenceIDs), forKey: sentencesKey)
        defaults.set(todayCompletedCount, forKey: todayCountKey)
        defaults.set(Self.dayFormatter.string(from: Date()), forKey: todayDateKey)

        if let encoded = try? JSONEncoder().encode(savedSentences) {
            defaults.set(encoded, forKey: savedKey)
        }
    }

    private func load() {
        let defaults = UserDefaults.standard
        if let words = defaults.stringArray(forKey: wordsKey) {
            masteredWordIDs = Set(words)
        }
        if let sents = defaults.stringArray(forKey: sentencesKey) {
            masteredSentenceIDs = Set(sents)
        }
        if let data = defaults.data(forKey: savedKey),
           let decoded = try? JSONDecoder().decode([SavedSentence].self, from: data) {
            savedSentences = decoded
        } else {
            // Mẫu câu khởi đầu để người dùng thấy ngay cách dùng
            savedSentences = [
                SavedSentence(
                    korean: "저는 커피를 마시고 싶어요.",
                    ipa: HangulIPAEngine.toIPA("저는 커피를 마시고 싶어요."),
                    vietnamese: "Tôi muốn uống cà phê.",
                    note: "Mẫu câu quán cà phê"
                ),
                SavedSentence(
                    korean: "한국어를 열심히 공부해요.",
                    ipa: HangulIPAEngine.toIPA("한국어를 열심히 공부해요."),
                    vietnamese: "Tôi học tiếng Hàn chăm chỉ.",
                    note: "Luyện mỗi ngày"
                )
            ]
        }

        refreshTodayDateIfNeeded()
        todayCompletedCount = defaults.integer(forKey: todayCountKey)
    }

    private static let dayFormatter: DateFormatter = {
        let df = DateFormatter()
        df.dateFormat = "yyyy-MM-dd"
        return df
    }()
}
