import SwiftUI

struct SentenceBuilderView: View {
    @EnvironmentObject var speechManager: SpeechManager
    @EnvironmentObject var learningStore: LearningStore

    @State private var selectedSubject: SubjectBlock = KoreanData.subjectBlocks[0]
    @State private var selectedObject: ObjectBlock = KoreanData.objectBlocks[0]
    @State private var selectedVerb: VerbBlock = KoreanData.verbBlocks[0]
    @State private var selectedTense: SentenceTense = .want
    @State private var savedToast = false

    @State private var builderMode = 0 // 0: Ghép câu S-O-V, 1: Tạo câu từ từ mới, 2: Sổ câu đã lưu

    private var conjugatedVerb: String {
        switch selectedTense {
        case .present: return selectedVerb.politePresent
        case .past: return selectedVerb.politePast
        case .want: return selectedVerb.politeWant
        case .request: return selectedVerb.politeRequest
        }
    }

    private var fullKoreanSentence: String {
        if selectedTense == .request {
            return "\(selectedObject.koreanWithParticle) \(conjugatedVerb)."
        }
        return "\(selectedSubject.koreanWithParticle) \(selectedObject.koreanWithParticle) \(conjugatedVerb)."
    }

    private var fullVietnameseSentence: String {
        if selectedTense == .request {
            return "Xin hãy \(selectedVerb.vietnameseRoot) \(selectedObject.vietnamese)."
        }
        return "\(selectedSubject.vietnamese) \(selectedTense.vietnamesePrefix)\(selectedVerb.vietnameseRoot) \(selectedObject.vietnamese)."
    }

    private var compatibleVerbs: [VerbBlock] {
        let matched = KoreanData.verbBlocks.filter { $0.compatibleTags.contains(selectedObject.categoryTag) }
        return matched.isEmpty ? KoreanData.verbBlocks : matched
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    Picker("Chế độ tạo câu", selection: $builderMode) {
                        Text("Ghép câu S-O-V").tag(0)
                        Text("Từ mới → Câu").tag(1)
                        Text("Sổ câu (\(learningStore.savedSentences.count))").tag(2)
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)

                    if builderMode == 0 {
                        sovBuilderSection
                    } else if builderMode == 1 {
                        wordToSentenceSection
                    } else {
                        savedSentencesSection
                    }
                }
                .padding(.vertical, 12)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Tạo Câu Tiếng Hàn")
        }
    }

    // MARK: - 1. Ghép câu S-O-V trực quan

    private var sovBuilderSection: some View {
        VStack(spacing: 16) {
            // Live Output Card
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("Cấu trúc tiếng Hàn: Chủ ngữ + Tân ngữ + Động từ")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                    Spacer()
                }

                // Color-coded Korean blocks
                HStack(spacing: 6) {
                    if selectedTense != .request {
                        Text(selectedSubject.koreanWithParticle)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(Color.blue.opacity(0.14))
                            .foregroundStyle(.blue)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }

                    Text(selectedObject.koreanWithParticle)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color.orange.opacity(0.14))
                        .foregroundStyle(.orange)
                        .clipShape(RoundedRectangle(cornerRadius: 8))

                    Text(conjugatedVerb)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color.green.opacity(0.14))
                        .foregroundStyle(.green)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                .font(.title3.weight(.bold))
                .minimumScaleFactor(0.75)
                .lineLimit(1)

                Text(HangulIPAEngine.toIPA(fullKoreanSentence))
                    .font(.subheadline.monospaced().weight(.semibold))
                    .foregroundStyle(.indigo)

                Text("→ \(fullVietnameseSentence)")
                    .font(.headline)

                HStack(spacing: 10) {
                    Button {
                        speechManager.speak(fullKoreanSentence, slow: false)
                    } label: {
                        Label("Nghe câu", systemImage: "speaker.wave.2.fill")
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.indigo)

                    Button {
                        speechManager.speak(fullKoreanSentence, slow: true)
                    } label: {
                        Label("Chậm", systemImage: "tortoise.fill")
                    }
                    .buttonStyle(.bordered)
                    .tint(.orange)

                    Spacer()

                    Button {
                        learningStore.addSavedSentence(
                            korean: fullKoreanSentence,
                            vietnamese: fullVietnameseSentence,
                            note: "Tự ghép: \(selectedTense.rawValue)"
                        )
                        savedToast = true
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                            savedToast = false
                        }
                    } label: {
                        Label(savedToast ? "Đã lưu" : "Lưu câu", systemImage: savedToast ? "checkmark" : "bookmark.fill")
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(savedToast ? .green : .teal)
                }
            }
            .padding()
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .padding(.horizontal)

            // Step 1: Subject
            if selectedTense != .request {
                blockSelector(title: "1. Chọn Chủ ngữ (S)", color: .blue) {
                    ForEach(KoreanData.subjectBlocks) { subj in
                        Button {
                            selectedSubject = subj
                        } label: {
                            VStack(spacing: 2) {
                                Text(subj.koreanWithParticle).font(.subheadline.weight(.bold))
                                Text(subj.vietnamese).font(.caption2)
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(selectedSubject.id == subj.id ? Color.blue : Color(.secondarySystemGroupedBackground))
                            .foregroundStyle(selectedSubject.id == subj.id ? .white : .primary)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }
                }
            }

            // Step 2: Object / Place
            blockSelector(title: "2. Chọn Tân ngữ / Địa điểm (O)", color: .orange) {
                ForEach(KoreanData.objectBlocks) { obj in
                    Button {
                        selectedObject = obj
                        if !compatibleVerbs.contains(where: { $0.id == selectedVerb.id }),
                           let firstMatch = compatibleVerbs.first {
                            selectedVerb = firstMatch
                        }
                    } label: {
                        VStack(spacing: 2) {
                            Text(obj.koreanWithParticle).font(.subheadline.weight(.bold))
                            Text(obj.vietnamese).font(.caption2)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(selectedObject.id == obj.id ? Color.orange : Color(.secondarySystemGroupedBackground))
                        .foregroundStyle(selectedObject.id == obj.id ? .white : .primary)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
            }

            // Step 3: Verb
            blockSelector(title: "3. Chọn Động từ phù hợp (V)", color: .green) {
                ForEach(compatibleVerbs) { verb in
                    Button {
                        selectedVerb = verb
                    } label: {
                        VStack(spacing: 2) {
                            Text(verb.dictionaryForm).font(.subheadline.weight(.bold))
                            Text(verb.vietnameseRoot).font(.caption2)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(selectedVerb.id == verb.id ? Color.green : Color(.secondarySystemGroupedBackground))
                        .foregroundStyle(selectedVerb.id == verb.id ? .white : .primary)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
            }

            // Step 4: Tense / Mood
            blockSelector(title: "4. Chọn Thì & Sắc thái câu", color: .indigo) {
                ForEach(SentenceTense.allCases) { tense in
                    Button {
                        selectedTense = tense
                    } label: {
                        Text(tense.rawValue)
                            .font(.caption.weight(.semibold))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 10)
                            .background(selectedTense == tense ? Color.indigo : Color(.secondarySystemGroupedBackground))
                            .foregroundStyle(selectedTense == tense ? .white : .primary)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
            }
        }
    }

    private func blockSelector<Content: View>(title: String, color: Color, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(color)
                .padding(.horizontal)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    content()
                }
                .padding(.horizontal)
            }
        }
    }

    // MARK: - 2. Tạo câu từ từ mới để dễ nhớ từ

    private var wordToSentenceSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Chọn một từ mới để xem câu giao tiếp gắn liền với từ đó — giúp nhớ từ theo ngữ cảnh thực tế:")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .padding(.horizontal)

            LazyVStack(spacing: 12) {
                ForEach(KoreanData.vocabulary) { word in
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text(word.hangul)
                                .font(.headline.weight(.bold))
                                .foregroundStyle(.indigo)
                            Text("(\(word.meaning))")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                            Spacer()
                            Button {
                                learningStore.addSavedSentence(
                                    korean: word.exampleKorean,
                                    vietnamese: word.exampleMeaning,
                                    note: "Nhớ từ: \(word.hangul)"
                                )
                            } label: {
                                Label("Lưu", systemImage: "bookmark")
                                    .font(.caption.weight(.semibold))
                            }
                            .buttonStyle(.bordered)
                            .tint(.teal)
                        }

                        Text(word.exampleKorean)
                            .font(.title3.weight(.semibold))

                        Text(word.exampleIPA)
                            .font(.caption.monospaced())
                            .foregroundStyle(.orange)

                        HStack {
                            Text("→ \(word.exampleMeaning)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                            Spacer()
                            Button {
                                speechManager.speak(word.exampleKorean)
                            } label: {
                                Image(systemName: "speaker.wave.2.circle.fill")
                                    .font(.title2)
                                    .foregroundStyle(.indigo)
                            }
                        }
                    }
                    .padding()
                    .background(Color(.secondarySystemGroupedBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }
            }
            .padding(.horizontal)
        }
    }

    // MARK: - 3. Sổ câu đã lưu

    private var savedSentencesSection: some View {
        VStack(spacing: 12) {
            if learningStore.savedSentences.isEmpty {
                ContentUnavailableView(
                    "Chưa có câu nào được lưu",
                    systemImage: "bookmark.slash",
                    description: Text("Hãy ghép câu ở tab 'Ghép câu S-O-V' và bấm Lưu để luyện hàng ngày.")
                )
                .padding(.top, 40)
            } else {
                LazyVStack(spacing: 12) {
                    ForEach(learningStore.savedSentences) { item in
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text(item.korean)
                                    .font(.headline.weight(.bold))
                                Spacer()
                                Button {
                                    speechManager.speak(item.korean)
                                } label: {
                                    Image(systemName: "speaker.wave.2.circle.fill")
                                        .font(.title2)
                                        .foregroundStyle(.indigo)
                                }
                                Button {
                                    learningStore.removeSavedSentence(item)
                                } label: {
                                    Image(systemName: "trash")
                                        .font(.subheadline)
                                        .foregroundStyle(.red)
                                }
                            }

                            Text(item.ipa)
                                .font(.caption.monospaced())
                                .foregroundStyle(.orange)

                            Text(item.vietnamese)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)

                            if !item.note.isEmpty {
                                Text(item.note)
                                    .font(.caption2)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 3)
                                    .background(Color.teal.opacity(0.12))
                                    .foregroundStyle(.teal)
                                    .clipShape(Capsule())
                            }
                        }
                        .padding()
                        .background(Color(.secondarySystemGroupedBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}
