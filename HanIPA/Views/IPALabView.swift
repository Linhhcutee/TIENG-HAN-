import SwiftUI

struct IPALabView: View {
    @EnvironmentObject var speechManager: SpeechManager
    @Binding var showQuickIPA: Bool

    @State private var selectedCategory: IPACategory = .basicConsonant
    @State private var selectedChar: IPACharacter = KoreanData.ipaCharacters[0]
    @State private var showMixer = false

    // Syllable Mixer state
    @State private var choIndex = 0  // ㄱ
    @State private var jungIndex = 0 // ㅏ
    @State private var jongIndex = 0 // none

    private var filteredChars: [IPACharacter] {
        KoreanData.ipaCharacters.filter { $0.category == selectedCategory }
    }

    private var mixedSyllable: String {
        HangulIPAEngine.composeSyllable(choIndex: choIndex, jungIndex: jungIndex, jongIndex: jongIndex)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    // Header banner: Chuyển đổi nhanh Bảng IPA <-> Ghép âm trực quan
                    Picker("Chế độ", selection: $showMixer) {
                        Text("Bảng Âm & IPA").tag(false)
                        Text("Ghép Âm Trực Quan").tag(true)
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)

                    if showMixer {
                        syllableMixerSection
                    } else {
                        ipaChartSection
                    }
                }
                .padding(.vertical, 12)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Học IPA Tiếng Hàn")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        speechManager.isSlowMode.toggle()
                    } label: {
                        Label(
                            speechManager.isSlowMode ? "Chậm 0.6x" : "Chuẩn 1.0x",
                            systemImage: speechManager.isSlowMode ? "tortoise.fill" : "hare.fill"
                        )
                        .font(.caption.weight(.semibold))
                    }
                    .tint(speechManager.isSlowMode ? .orange : .indigo)
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showQuickIPA = true
                    } label: {
                        Label("Tra IPA", systemImage: "magnifyingglass")
                    }
                }
            }
        }
    }

    // MARK: - Bảng Âm & IPA

    private var ipaChartSection: some View {
        VStack(spacing: 16) {
            // Category pills
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(IPACategory.allCases) { category in
                        Button {
                            selectedCategory = category
                            if let first = KoreanData.ipaCharacters.first(where: { $0.category == category }) {
                                selectedChar = first
                            }
                        } label: {
                            Text(category.rawValue)
                                .font(.subheadline.weight(.semibold))
                                .padding(.horizontal, 14)
                                .padding(.vertical, 8)
                                .background(selectedCategory == category ? Color.indigo : Color(.secondarySystemGroupedBackground))
                                .foregroundStyle(selectedCategory == category ? .white : .primary)
                                .clipShape(Capsule())
                        }
                    }
                }
                .padding(.horizontal)
            }

            // Selected Character Detail Card
            VStack(alignment: .leading, spacing: 14) {
                HStack(alignment: .center, spacing: 16) {
                    Text(selectedChar.hangul)
                        .font(.system(size: 64, weight: .bold))
                        .frame(width: 92, height: 92)
                        .background(Color.indigo.opacity(0.12))
                        .foregroundStyle(.indigo)
                        .clipShape(RoundedRectangle(cornerRadius: 20))

                    VStack(alignment: .leading, spacing: 6) {
                        Text(selectedChar.name)
                            .font(.headline)

                        HStack(spacing: 10) {
                            Text("IPA: \(selectedChar.ipa)")
                                .font(.subheadline.monospaced().weight(.bold))
                                .padding(.horizontal, 10)
                                .padding(.vertical, 4)
                                .background(Color.orange.opacity(0.15))
                                .foregroundStyle(.orange)
                                .clipShape(Capsule())

                            Text("(\(selectedChar.romanization))")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }

                        HStack(spacing: 10) {
                            Button {
                                speechManager.speak(selectedChar.exampleWord)
                            } label: {
                                Label("Nghe mẫu", systemImage: "speaker.wave.2.fill")
                                    .font(.caption.weight(.semibold))
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(.indigo)

                            Button {
                                speechManager.speak(selectedChar.exampleWord, slow: true)
                            } label: {
                                Label("Chậm", systemImage: "tortoise.fill")
                                    .font(.caption.weight(.semibold))
                            }
                            .buttonStyle(.bordered)
                            .tint(.orange)
                        }
                    }
                    Spacer()
                }

                Divider()

                VStack(alignment: .leading, spacing: 8) {
                    Label("Mẹo phát âm cho người Việt", systemImage: "lightbulb.fill")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(.indigo)
                    Text(selectedChar.vietnameseTip)
                        .font(.subheadline)
                }

                VStack(alignment: .leading, spacing: 6) {
                    Label("Khẩu hình & Vị trí lưỡi", systemImage: "mouth.fill")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(.teal)
                    Text(selectedChar.mouthPosition)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Từ ví dụ: \(selectedChar.exampleWord)  \(selectedChar.exampleIPA)")
                            .font(.subheadline.weight(.semibold))
                        Text("Nghĩa: \(selectedChar.exampleMeaning)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Button {
                        speechManager.speak(selectedChar.exampleWord)
                    } label: {
                        Image(systemName: "play.circle.fill")
                            .font(.title2)
                            .foregroundStyle(.indigo)
                    }
                }
                .padding(12)
                .background(Color(.tertiarySystemGroupedBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .padding()
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .padding(.horizontal)

            // Grid of characters in category
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 4), spacing: 10) {
                ForEach(filteredChars) { item in
                    Button {
                        selectedChar = item
                        speechManager.speak(item.exampleWord)
                    } label: {
                        VStack(spacing: 4) {
                            Text(item.hangul)
                                .font(.title.weight(.bold))
                            Text(item.ipa)
                                .font(.caption2.monospaced())
                                .lineLimit(1)
                                .minimumScaleFactor(0.75)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(
                            selectedChar.id == item.id
                            ? Color.indigo
                            : Color(.secondarySystemGroupedBackground)
                        )
                        .foregroundStyle(selectedChar.id == item.id ? .white : .primary)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(selectedChar.id == item.id ? Color.indigo : Color.clear, lineWidth: 2)
                        )
                    }
                }
            }
            .padding(.horizontal)
        }
    }

    // MARK: - Ghép Âm Trực Quan (Syllable Mixer)

    private var syllableMixerSection: some View {
        VStack(spacing: 16) {
            // Result Display
            VStack(spacing: 10) {
                Text("Âm tiết ghép được")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)

                Text(mixedSyllable)
                    .font(.system(size: 76, weight: .bold))
                    .foregroundStyle(.indigo)

                HStack(spacing: 12) {
                    Text("IPA: \(HangulIPAEngine.toIPA(mixedSyllable))")
                        .font(.title3.monospaced().weight(.bold))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.orange.opacity(0.14))
                        .foregroundStyle(.orange)
                        .clipShape(Capsule())

                    Text("[\(HangulIPAEngine.toRomanization(mixedSyllable))]")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                HStack(spacing: 12) {
                    Button {
                        speechManager.speak(mixedSyllable, slow: false)
                    } label: {
                        Label("Phát âm", systemImage: "speaker.wave.2.fill")
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.indigo)

                    Button {
                        speechManager.speak(mixedSyllable, slow: true)
                    } label: {
                        Label("Đọc chậm", systemImage: "tortoise.fill")
                    }
                    .buttonStyle(.bordered)
                    .tint(.orange)
                }
                .padding(.top, 4)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .padding(.horizontal)

            // 1. Phụ âm đầu (Choseong)
            mixerPickerRow(
                title: "1. Phụ âm đầu (초성)",
                items: HangulIPAEngine.choseongList,
                selectedIndex: $choIndex,
                accent: .indigo
            )

            // 2. Nguyên âm (Jungseong)
            mixerPickerRow(
                title: "2. Nguyên âm (중성)",
                items: HangulIPAEngine.jungseongList,
                selectedIndex: $jungIndex,
                accent: .teal
            )

            // 3. Phụ âm cuối / Batchim (Jongseong)
            VStack(alignment: .leading, spacing: 8) {
                Text("3. Phụ âm cuối / Batchim (종성)")
                    .font(.subheadline.weight(.semibold))
                    .padding(.horizontal)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(0..<HangulIPAEngine.jongseongList.count, id: \.self) { idx in
                            let label = idx == 0 ? "Không" : HangulIPAEngine.jongseongList[idx]
                            Button {
                                jongIndex = idx
                                speechManager.speak(mixedSyllable)
                            } label: {
                                Text(label)
                                    .font(idx == 0 ? .caption.weight(.semibold) : .title3.weight(.bold))
                                    .frame(minWidth: idx == 0 ? 58 : 44, minHeight: 44)
                                    .background(jongIndex == idx ? Color.orange : Color(.secondarySystemGroupedBackground))
                                    .foregroundStyle(jongIndex == idx ? .white : .primary)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                            }
                        }
                    }
                    .padding(.horizontal)
                }
            }
        }
    }

    private func mixerPickerRow(title: String, items: [String], selectedIndex: Binding<Int>, accent: Color) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .padding(.horizontal)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(0..<items.count, id: \.self) { idx in
                        Button {
                            selectedIndex.wrappedValue = idx
                            speechManager.speak(mixedSyllable)
                        } label: {
                            Text(items[idx])
                                .font(.title3.weight(.bold))
                                .frame(width: 44, height: 44)
                                .background(selectedIndex.wrappedValue == idx ? accent : Color(.secondarySystemGroupedBackground))
                                .foregroundStyle(selectedIndex.wrappedValue == idx ? .white : .primary)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}
