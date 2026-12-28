import SwiftUI

struct ContentView: View {
    @EnvironmentObject var speechManager: SpeechManager
    @EnvironmentObject var learningStore: LearningStore

    @State private var selectedTab = 0
    @State private var showQuickIPA = false

    var body: some View {
        TabView(selection: $selectedTab) {
            IPALabView(showQuickIPA: $showQuickIPA)
                .tabItem {
                    Label("IPA & Ghép âm", systemImage: "waveform.and.mic")
                }
                .tag(0)

            VocabularyView()
                .tabItem {
                    Label("Từ vựng", systemImage: "rectangle.stack.fill")
                }
                .tag(1)

            SentenceBuilderView()
                .tabItem {
                    Label("Tạo câu", systemImage: "text.bubble.fill")
                }
                .tag(2)

            ConversationPracticeView()
                .tabItem {
                    Label("Giao tiếp", systemImage: "person.2.wave.2.fill")
                }
                .tag(3)
        }
        .tint(Color.indigo)
        .sheet(isPresented: $showQuickIPA) {
            QuickIPATranslatorSheet()
        }
    }
}

/// Sheet tra phiên âm IPA tức thì cho bất kỳ từ/câu tiếng Hàn nào
struct QuickIPATranslatorSheet: View {
    @EnvironmentObject var speechManager: SpeechManager
    @EnvironmentObject var learningStore: LearningStore
    @Environment(\.dismiss) private var dismiss

    @State private var inputKorean = "한국어를 매일 연습해요"
    @State private var vietnameseNote = ""
    @State private var savedFeedback = false

    private var computedIPA: String {
        HangulIPAEngine.toIPA(inputKorean)
    }

    private var computedRomanization: String {
        HangulIPAEngine.toRomanization(inputKorean)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("Nhập hoặc dán chữ tiếng Hàn để xem phiên âm IPA chuẩn (tự động áp dụng liên âm & biến âm) và nghe phát âm.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Chữ Hangul")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.secondary)

                        TextField("Ví dụ: 감사합니다", text: $inputKorean, axis: .vertical)
                            .font(.title3.weight(.medium))
                            .padding()
                            .background(Color(.secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }

                    if !inputKorean.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Phiên âm IPA")
                                        .font(.caption.weight(.semibold))
                                        .foregroundStyle(.indigo)
                                    Text(computedIPA)
                                        .font(.title2.monospaced().weight(.bold))
                                        .foregroundStyle(.primary)
                                }
                                Spacer()
                            }

                            Divider()

                            VStack(alignment: .leading, spacing: 4) {
                                Text("Đọc gần đúng (Latin)")
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(.secondary)
                                Text(computedRomanization)
                                    .font(.body)
                                    .foregroundStyle(.secondary)
                            }

                            HStack(spacing: 12) {
                                Button {
                                    speechManager.speak(inputKorean, slow: false)
                                } label: {
                                    Label("Nghe chuẩn", systemImage: "speaker.wave.2.fill")
                                        .frame(maxWidth: .infinity)
                                }
                                .buttonStyle(.borderedProminent)
                                .tint(.indigo)

                                Button {
                                    speechManager.speak(inputKorean, slow: true)
                                } label: {
                                    Label("Nghe chậm", systemImage: "tortoise.fill")
                                        .frame(maxWidth: .infinity)
                                }
                                .buttonStyle(.bordered)
                                .tint(.indigo)
                            }
                        }
                        .padding()
                        .background(Color.indigo.opacity(0.08))
                        .clipShape(RoundedRectangle(cornerRadius: 16))

                        VStack(alignment: .leading, spacing: 10) {
                            Text("Lưu thành câu của tôi (tuỳ chọn)")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.secondary)
                            TextField("Nghĩa tiếng Việt (ví dụ: Tôi luyện tiếng Hàn mỗi ngày)", text: $vietnameseNote)
                                .padding(12)
                                .background(Color(.secondarySystemBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 12))

                            Button {
                                learningStore.addSavedSentence(
                                    korean: inputKorean,
                                    vietnamese: vietnameseNote.isEmpty ? "(Câu tự tra IPA)" : vietnameseNote,
                                    note: "Từ công cụ tra IPA"
                                )
                                savedFeedback = true
                            } label: {
                                Label(savedFeedback ? "Đã lưu vào sổ câu!" : "Lưu vào sổ câu để luyện", systemImage: savedFeedback ? "checkmark.circle.fill" : "bookmark.fill")
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(savedFeedback ? .green : .teal)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Tra IPA Nhanh")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Đóng") { dismiss() }
                }
            }
        }
    }
}
