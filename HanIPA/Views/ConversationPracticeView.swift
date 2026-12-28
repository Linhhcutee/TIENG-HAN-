import SwiftUI

enum DrillMode: String, CaseIterable, Identifiable {
    case listenRepeat = "Nghe & Thuộc"
    case wordPuzzle = "Xếp câu"
    case clozeRecall = "Điền từ"

    var id: String { rawValue }
}

struct ConversationPracticeView: View {
    @EnvironmentObject var speechManager: SpeechManager
    @EnvironmentObject var learningStore: LearningStore

    @State private var selectedTopic: ConversationTopic = .cafe
    @State private var drillMode: DrillMode = .listenRepeat
    @State private var activeDrillSentence: DailySentence? = nil

    private var topicSentences: [DailySentence] {
        KoreanData.dailySentences.filter { $0.topic == selectedTopic }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    // Daily Progress Card
                    dailyProgressCard

                    // Topic Pills
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(ConversationTopic.allCases) { topic in
                                Button {
                                    selectedTopic = topic
                                } label: {
                                    Label(topic.rawValue, systemImage: topic.icon)
                                        .font(.caption.weight(.semibold))
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(selectedTopic == topic ? Color.indigo : Color(.secondarySystemGroupedBackground))
                                        .foregroundStyle(selectedTopic == topic ? .white : .primary)
                                        .clipShape(Capsule())
                                }
                            }
                        }
                        .padding(.horizontal)
                    }

                    // Mode Selector
                    Picker("Chế độ luyện", selection: $drillMode) {
                        ForEach(DrillMode.allCases) { mode in
                            Text(mode.rawValue).tag(mode)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)

                    // Sentence List
                    LazyVStack(spacing: 12) {
                        ForEach(topicSentences) { sentence in
                            DailySentenceCard(
                                sentence: sentence,
                                drillMode: drillMode,
                                onStartDrill: {
                                    activeDrillSentence = sentence
                                }
                            )
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical, 12)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Luyện Giao Tiếp Hàng Ngày")
            .sheet(item: $activeDrillSentence) { sentence in
                SentenceDrillSheet(sentence: sentence, initialMode: drillMode)
            }
        }
    }

    private var dailyProgressCard: some View {
        let masteredCount = learningStore.masteredSentenceIDs.count
        let totalCount = learningStore.totalDailySentenceCount

        return HStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Mục tiêu hôm nay: \(learningStore.todayCompletedCount)/\(learningStore.dailyGoalCount) lượt luyện")
                    .font(.subheadline.weight(.bold))
                Text("Đã thuộc \(masteredCount)/\(totalCount) mẫu câu giao tiếp thực tế")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            ZStack {
                Circle()
                    .stroke(Color.indigo.opacity(0.2), lineWidth: 6)
                Circle()
                    .trim(from: 0, to: totalCount > 0 ? CGFloat(masteredCount) / CGFloat(totalCount) : 0)
                    .stroke(Color.indigo, style: StrokeStyle(lineWidth: 6, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                Text("\(Int((totalCount > 0 ? Double(masteredCount) / Double(totalCount) : 0) * 100))%")
                    .font(.caption2.weight(.bold))
            }
            .frame(width: 48, height: 48)
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding(.horizontal)
    }
}

struct DailySentenceCard: View {
    @EnvironmentObject var speechManager: SpeechManager
    @EnvironmentObject var learningStore: LearningStore

    let sentence: DailySentence
    let drillMode: DrillMode
    let onStartDrill: () -> Void

    private var isMastered: Bool {
        learningStore.masteredSentenceIDs.contains(sentence.id)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(sentence.korean)
                        .font(.headline.weight(.bold))
                    Text(sentence.ipa)
                        .font(.caption.monospaced().weight(.semibold))
                        .foregroundStyle(.orange)
                    Text(sentence.vietnamese)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Button {
                    learningStore.toggleSentenceMastered(sentence.id)
                } label: {
                    Image(systemName: isMastered ? "checkmark.seal.fill" : "checkmark.seal")
                        .font(.title2)
                        .foregroundStyle(isMastered ? .green : .secondary)
                }
            }

            Text("💡 \(sentence.usageTip)")
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(8)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.tertiarySystemGroupedBackground))
                .clipShape(RoundedRectangle(cornerRadius: 10))

            HStack(spacing: 10) {
                Button {
                    speechManager.speak(sentence.korean, slow: false)
                } label: {
                    Label("Nghe", systemImage: "speaker.wave.2.fill")
                        .font(.caption.weight(.semibold))
                }
                .buttonStyle(.borderedProminent)
                .tint(.indigo)

                Button {
                    speechManager.speak(sentence.korean, slow: true)
                } label: {
                    Label("Chậm", systemImage: "tortoise.fill")
                        .font(.caption.weight(.semibold))
                }
                .buttonStyle(.bordered)
                .tint(.orange)

                Spacer()

                if drillMode != .listenRepeat {
                    Button {
                        onStartDrill()
                    } label: {
                        Label(drillMode == .wordPuzzle ? "Luyện xếp câu" : "Luyện điền từ", systemImage: "gamecontroller.fill")
                            .font(.caption.weight(.bold))
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.teal)
                }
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

// MARK: - Interactive Sentence Drill Sheet (Xếp từ & Điền từ)

struct SentenceDrillSheet: View {
    @EnvironmentObject var speechManager: SpeechManager
    @EnvironmentObject var learningStore: LearningStore
    @Environment(\.dismiss) private var dismiss

    let sentence: DailySentence
    let initialMode: DrillMode

    @State private var mode: DrillMode
    @State private var availableChunks: [String] = []
    @State private var chosenChunks: [String] = []
    @State private var clozeInput = ""
    @State private var resultState: DrillResult? = nil

    enum DrillResult {
        case correct
        case incorrect
    }

    init(sentence: DailySentence, initialMode: DrillMode) {
        self.sentence = sentence
        self.initialMode = initialMode
        _mode = State(initialValue: initialMode == .listenRepeat ? .wordPuzzle : initialMode)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Picker("Kiểu luyện", selection: $mode) {
                    Text("Xếp từ thành câu").tag(DrillMode.wordPuzzle)
                    Text("Điền từ vào chỗ trống").tag(DrillMode.clozeRecall)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                // Vietnamese Prompt + Audio Hint
                VStack(spacing: 10) {
                    Text("Hãy nói câu này bằng tiếng Hàn:")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)

                    Text(sentence.vietnamese)
                        .font(.title3.weight(.bold))
                        .multilineTextAlignment(.center)

                    Text("Gợi ý IPA: \(sentence.ipa)")
                        .font(.caption.monospaced())
                        .foregroundStyle(.orange)
                        .multilineTextAlignment(.center)

                    Button {
                        speechManager.speak(sentence.korean, slow: true)
                    } label: {
                        Label("Nghe gợi ý chậm", systemImage: "speaker.wave.2.fill")
                            .font(.caption.weight(.semibold))
                    }
                    .buttonStyle(.bordered)
                    .tint(.indigo)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color(.secondarySystemGroupedBackground))
                .clipShape(RoundedRectangle(cornerRadius: 18))
                .padding(.horizontal)

                if mode == .wordPuzzle {
                    wordPuzzleBody
                } else {
                    clozeRecallBody
                }

                if let resultState {
                    HStack {
                        Image(systemName: resultState == .correct ? "checkmark.circle.fill" : "xmark.circle.fill")
                        Text(resultState == .correct ? "Chính xác! Bạn đã thuộc câu này!" : "Chưa đúng, thử sắp xếp lại nhé!")
                            .font(.subheadline.weight(.bold))
                    }
                    .foregroundStyle(resultState == .correct ? .green : .red)
                }

                Spacer()
            }
            .padding(.top)
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Luyện Thuộc Câu")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Đóng") { dismiss() }
                }
            }
            .onAppear {
                resetPuzzle()
            }
        }
    }

    private var wordPuzzleBody: some View {
        VStack(spacing: 16) {
            // Chosen area
            VStack(alignment: .leading, spacing: 8) {
                Text("Câu bạn ghép:")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)

                FlowChunksView(items: chosenChunks, bgColor: .indigo, fgColor: .white) { index in
                    let removed = chosenChunks.remove(at: index)
                    availableChunks.append(removed)
                    resultState = nil
                }
                .frame(minHeight: 58)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(10)
                .background(Color(.secondarySystemGroupedBackground))
                .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .padding(.horizontal)

            // Available chunks
            VStack(alignment: .leading, spacing: 8) {
                Text("Chạm vào các mảnh từ bên dưới:")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)

                FlowChunksView(items: availableChunks, bgColor: Color(.secondarySystemGroupedBackground), fgColor: .primary) { index in
                    let picked = availableChunks.remove(at: index)
                    chosenChunks.append(picked)
                    resultState = nil
                }
            }
            .padding(.horizontal)

            HStack(spacing: 12) {
                Button("Làm lại") {
                    resetPuzzle()
                }
                .buttonStyle(.bordered)

                Button("Kiểm tra") {
                    let built = chosenChunks.joined(separator: " ")
                    if built == sentence.korean {
                        resultState = .correct
                        learningStore.markSentenceMastered(sentence.id)
                        speechManager.speak(sentence.korean)
                    } else {
                        resultState = .incorrect
                    }
                }
                .buttonStyle(.borderedProminent)
                .tint(.indigo)
                .disabled(chosenChunks.isEmpty)
            }
        }
    }

    private var clozeRecallBody: some View {
        VStack(spacing: 16) {
            Text(sentence.clozePrompt)
                .font(.title2.weight(.bold))
                .multilineTextAlignment(.center)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color(.secondarySystemGroupedBackground))
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding(.horizontal)

            TextField("Nhập từ còn thiếu (Hangul)...", text: $clozeInput)
                .font(.title3)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding()
                .background(Color(.secondarySystemGroupedBackground))
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .padding(.horizontal)

            HStack(spacing: 12) {
                Button("Gợi ý từ") {
                    clozeInput = sentence.clozeMissingWord
                }
                .buttonStyle(.bordered)

                Button("Kiểm tra") {
                    let clean = clozeInput.trimmingCharacters(in: .whitespacesAndNewlines)
                    if clean == sentence.clozeMissingWord {
                        resultState = .correct
                        learningStore.markSentenceMastered(sentence.id)
                        speechManager.speak(sentence.korean)
                    } else {
                        resultState = .incorrect
                    }
                }
                .buttonStyle(.borderedProminent)
                .tint(.indigo)
            }
        }
    }

    private func resetPuzzle() {
        chosenChunks = []
        availableChunks = sentence.chunks.shuffled()
        resultState = nil
    }
}

/// Hiển thị các mảnh từ tự động xuống dòng gọn gàng
struct FlowChunksView: View {
    let items: [String]
    let bgColor: Color
    let fgColor: Color
    let onTap: (Int) -> Void

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 84), spacing: 8)], alignment: .leading, spacing: 8) {
            ForEach(Array(items.enumerated()), id: \.offset) { index, text in
                Button {
                    onTap(index)
                } label: {
                    Text(text)
                        .font(.subheadline.weight(.bold))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .frame(maxWidth: .infinity)
                        .background(bgColor)
                        .foregroundStyle(fgColor)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }
        }
    }
}
