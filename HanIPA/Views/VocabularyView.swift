import SwiftUI

struct VocabularyView: View {
    @EnvironmentObject var speechManager: SpeechManager
    @EnvironmentObject var learningStore: LearningStore

    @State private var selectedTopic: VocabTopic? = nil
    @State private var searchText = ""
    @State private var showFlashcards = false
    @State private var onlyUnmastered = false

    private var filteredWords: [VocabWord] {
        KoreanData.vocabulary.filter { word in
            let matchesTopic = selectedTopic == nil || word.topic == selectedTopic
            let matchesFilter = !onlyUnmastered || !learningStore.masteredWordIDs.contains(word.id)
            let matchesSearch = searchText.isEmpty ||
                word.hangul.localizedCaseInsensitiveContains(searchText) ||
                word.meaning.localizedCaseInsensitiveContains(searchText) ||
                word.romanization.localizedCaseInsensitiveContains(searchText)
            return matchesTopic && matchesFilter && matchesSearch
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    // Progress Header
                    progressBanner

                    // Topic Filter Pills
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            topicPill(title: "Tất cả", icon: "square.grid.2x2.fill", isSelected: selectedTopic == nil) {
                                selectedTopic = nil
                            }
                            ForEach(VocabTopic.allCases) { topic in
                                topicPill(title: topic.rawValue, icon: topic.icon, isSelected: selectedTopic == topic) {
                                    selectedTopic = topic
                                }
                            }
                        }
                        .padding(.horizontal)
                    }

                    // Filter & Flashcard Action Row
                    HStack {
                        Toggle("Chỉ hiện từ chưa thuộc", isOn: $onlyUnmastered)
                            .font(.caption.weight(.medium))
                            .tint(.indigo)

                        Spacer()

                        Button {
                            showFlashcards = true
                        } label: {
                            Label("Học Flashcard", systemImage: "rectangle.portrait.on.rectangle.portrait.angled.fill")
                                .font(.caption.weight(.bold))
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.indigo)
                        .disabled(filteredWords.isEmpty)
                    }
                    .padding(.horizontal)

                    // Word Cards
                    if filteredWords.isEmpty {
                        ContentUnavailableView(
                            "Không có từ nào",
                            systemImage: "checkmark.seal.fill",
                            description: Text("Bạn đã thuộc hết các từ trong mục này hoặc thử đổi bộ lọc.")
                        )
                        .padding(.top, 40)
                    } else {
                        LazyVStack(spacing: 12) {
                            ForEach(filteredWords) { word in
                                VocabWordCard(word: word)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical, 12)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Từ Vựng & Mẹo Nhớ")
            .searchable(text: $searchText, prompt: "Tìm tiếng Hàn hoặc nghĩa tiếng Việt...")
            .sheet(isPresented: $showFlashcards) {
                FlashcardStudyView(words: filteredWords)
            }
        }
    }

    private var progressBanner: some View {
        let mastered = learningStore.masteredWordIDs.count
        let total = learningStore.totalVocabCount
        let ratio = total > 0 ? Double(mastered) / Double(total) : 0

        return VStack(alignment: .leading, spacing: 8) {
            HStack {
                Label("Tiến độ thuộc từ mới", systemImage: "sparkles")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(.indigo)
                Spacer()
                Text("\(mastered)/\(total) từ")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(.indigo)
            }

            ProgressView(value: ratio)
                .tint(.indigo)
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding(.horizontal)
    }

    private func topicPill(title: String, icon: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Label(title, systemImage: icon)
                .font(.caption.weight(.semibold))
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(isSelected ? Color.indigo : Color(.secondarySystemGroupedBackground))
                .foregroundStyle(isSelected ? .white : .primary)
                .clipShape(Capsule())
        }
    }
}

struct VocabWordCard: View {
    @EnvironmentObject var speechManager: SpeechManager
    @EnvironmentObject var learningStore: LearningStore

    let word: VocabWord
    @State private var isExpanded = false

    private var isMastered: Bool {
        learningStore.masteredWordIDs.contains(word.id)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 8) {
                        Text(word.hangul)
                            .font(.title2.weight(.bold))
                        Text(word.ipa)
                            .font(.subheadline.monospaced().weight(.semibold))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Color.orange.opacity(0.14))
                            .foregroundStyle(.orange)
                            .clipShape(Capsule())
                    }

                    Text(word.meaning)
                        .font(.headline)
                        .foregroundStyle(.primary)

                    Text("\(word.partOfSpeech) • [\(word.romanization)]")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                HStack(spacing: 8) {
                    Button {
                        speechManager.speak(word.hangul)
                    } label: {
                        Image(systemName: "speaker.wave.2.circle.fill")
                            .font(.title2)
                            .foregroundStyle(.indigo)
                    }

                    Button {
                        learningStore.toggleWordMastered(word.id)
                    } label: {
                        Image(systemName: isMastered ? "checkmark.circle.fill" : "circle")
                            .font(.title2)
                            .foregroundStyle(isMastered ? .green : .secondary)
                    }
                }
            }

            // Mẹo nhớ nhanh
            HStack(alignment: .top, spacing: 6) {
                Image(systemName: "lightbulb.fill")
                    .font(.caption)
                    .foregroundStyle(.yellow)
                    .padding(.top, 2)
                Text(word.memoryHook)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(10)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.tertiarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Câu ví dụ kèm IPA
            Button {
                withAnimation(.easeInOut(duration: 0.2)) {
                    isExpanded.toggle()
                }
            } label: {
                HStack {
                    Text(isExpanded ? "Ẩn câu ví dụ" : "Xem câu ví dụ & nghe cả câu")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.indigo)
                    Spacer()
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .font(.caption)
                        .foregroundStyle(.indigo)
                }
            }

            if isExpanded {
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(word.exampleKorean)
                            .font(.subheadline.weight(.bold))
                        Spacer()
                        Button {
                            speechManager.speak(word.exampleKorean)
                        } label: {
                            Image(systemName: "play.circle.fill")
                                .font(.title3)
                                .foregroundStyle(.indigo)
                        }
                        Button {
                            learningStore.addSavedSentence(
                                korean: word.exampleKorean,
                                vietnamese: word.exampleMeaning,
                                note: "Từ vựng: \(word.hangul)"
                            )
                        } label: {
                            Image(systemName: "bookmark.circle.fill")
                                .font(.title3)
                                .foregroundStyle(.teal)
                        }
                    }

                    Text(word.exampleIPA)
                        .font(.caption.monospaced())
                        .foregroundStyle(.orange)

                    Text("→ \(word.exampleMeaning)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding(10)
                .background(Color.indigo.opacity(0.07))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .stroke(isMastered ? Color.green.opacity(0.35) : Color.clear, lineWidth: 1.5)
        )
    }
}

// MARK: - Flashcard 3D Study Mode

struct FlashcardStudyView: View {
    @EnvironmentObject var speechManager: SpeechManager
    @EnvironmentObject var learningStore: LearningStore
    @Environment(\.dismiss) private var dismiss

    let words: [VocabWord]
    @State private var currentIndex = 0
    @State private var isFlipped = false

    private var currentWord: VocabWord {
        words[min(currentIndex, max(0, words.count - 1))]
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 22) {
                if words.isEmpty {
                    Text("Không có từ để ôn.")
                } else {
                    Text("Thẻ \(currentIndex + 1) / \(words.count)")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.secondary)

                    // Flip Card
                    ZStack {
                        RoundedRectangle(cornerRadius: 26)
                            .fill(Color(.secondarySystemGroupedBackground))
                            .shadow(color: .black.opacity(0.08), radius: 14, y: 6)

                        if !isFlipped {
                            // Front: Hangul + IPA + Audio
                            VStack(spacing: 14) {
                                Text(currentWord.topic.rawValue)
                                    .font(.caption.weight(.bold))
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 5)
                                    .background(Color.indigo.opacity(0.12))
                                    .foregroundStyle(.indigo)
                                    .clipShape(Capsule())

                                Text(currentWord.hangul)
                                    .font(.system(size: 54, weight: .bold))

                                Text(currentWord.ipa)
                                    .font(.title3.monospaced().weight(.semibold))
                                    .foregroundStyle(.orange)

                                Button {
                                    speechManager.speak(currentWord.hangul)
                                } label: {
                                    Label("Nghe phát âm", systemImage: "speaker.wave.2.fill")
                                }
                                .buttonStyle(.borderedProminent)
                                .tint(.indigo)

                                Text("Chạm vào thẻ để lật xem nghĩa & câu ví dụ")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .padding(.top, 8)
                            }
                            .padding(24)
                        } else {
                            // Back: Meaning + Memory Hook + Example Sentence
                            VStack(spacing: 14) {
                                Text(currentWord.meaning)
                                    .font(.title.weight(.bold))
                                    .multilineTextAlignment(.center)

                                Text(currentWord.memoryHook)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                    .multilineTextAlignment(.center)
                                    .padding(10)
                                    .background(Color(.tertiarySystemGroupedBackground))
                                    .clipShape(RoundedRectangle(cornerRadius: 12))

                                Divider()

                                VStack(spacing: 4) {
                                    Text(currentWord.exampleKorean)
                                        .font(.headline)
                                    Text(currentWord.exampleIPA)
                                        .font(.caption.monospaced())
                                        .foregroundStyle(.orange)
                                    Text(currentWord.exampleMeaning)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }

                                Button {
                                    speechManager.speak(currentWord.exampleKorean)
                                } label: {
                                    Label("Nghe câu ví dụ", systemImage: "play.fill")
                                        .font(.caption.weight(.bold))
                                }
                                .buttonStyle(.bordered)
                                .tint(.indigo)
                            }
                            .padding(24)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 360)
                    .padding(.horizontal)
                    .onTapGesture {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                            isFlipped.toggle()
                        }
                    }

                    // Action Buttons
                    HStack(spacing: 16) {
                        Button {
                            learningStore.markWordMastered(currentWord.id, mastered: false)
                            nextCard()
                        } label: {
                            Label("Cần ôn lại", systemImage: "arrow.counterclockwise")
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 6)
                        }
                        .buttonStyle(.bordered)
                        .tint(.orange)

                        Button {
                            learningStore.markWordMastered(currentWord.id, mastered: true)
                            nextCard()
                        } label: {
                            Label("Đã thuộc!", systemImage: "checkmark.circle.fill")
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 6)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.green)
                    }
                    .padding(.horizontal)
                }
                Spacer()
            }
            .padding(.top)
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Ôn Flashcard")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Xong") { dismiss() }
                }
            }
            .onAppear {
                if !words.isEmpty {
                    speechManager.speak(currentWord.hangul)
                }
            }
        }
    }

    private func nextCard() {
        isFlipped = false
        if currentIndex + 1 < words.count {
            currentIndex += 1
        } else {
            currentIndex = 0
        }
        speechManager.speak(currentWord.hangul)
    }
}
