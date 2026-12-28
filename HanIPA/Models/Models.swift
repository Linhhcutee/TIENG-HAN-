import Foundation

// MARK: - IPA & Hangul Models

enum IPACategory: String, CaseIterable, Identifiable {
    case basicConsonant = "Phụ âm cơ bản"
    case doubleConsonant = "Phụ âm căng"
    case basicVowel = "Nguyên âm cơ bản"
    case compoundVowel = "Nguyên âm ghép"

    var id: String { rawValue }
}

struct IPACharacter: Identifiable, Hashable {
    let id: String
    let hangul: String
    let name: String
    let ipa: String
    let romanization: String
    let category: IPACategory
    let vietnameseTip: String
    let mouthPosition: String
    let exampleWord: String
    let exampleIPA: String
    let exampleMeaning: String
}

// MARK: - Vocabulary Models

enum VocabTopic: String, CaseIterable, Identifiable {
    case greetings = "Chào hỏi"
    case food = "Ăn uống"
    case shopping = "Mua sắm"
    case travel = "Di chuyển"
    case workStudy = "Học & Làm"
    case dailyLife = "Sinh hoạt"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .greetings: return "hand.wave.fill"
        case .food: return "fork.knife"
        case .shopping: return "bag.fill"
        case .travel: return "tram.fill"
        case .workStudy: return "book.fill"
        case .dailyLife: return "sun.max.fill"
        }
    }

    var colorName: String {
        switch self {
        case .greetings: return "blue"
        case .food: return "orange"
        case .shopping: return "pink"
        case .travel: return "teal"
        case .workStudy: return "indigo"
        case .dailyLife: return "green"
        }
    }
}

struct VocabWord: Identifiable, Hashable {
    let id: String
    let hangul: String
    let ipa: String
    let romanization: String
    let meaning: String
    let partOfSpeech: String
    let topic: VocabTopic
    let memoryHook: String
    let exampleKorean: String
    let exampleIPA: String
    let exampleMeaning: String
}

// MARK: - Sentence Builder Models

struct SubjectBlock: Identifiable, Hashable {
    let id: String
    let koreanWithParticle: String
    let baseWord: String
    let particle: String
    let vietnamese: String
}

struct ObjectBlock: Identifiable, Hashable {
    let id: String
    let koreanWithParticle: String
    let baseWord: String
    let particle: String
    let vietnamese: String
    let categoryTag: String
}

struct VerbBlock: Identifiable, Hashable {
    let id: String
    let dictionaryForm: String
    let politePresent: String
    let politePast: String
    let politeWant: String
    let politeRequest: String
    let vietnameseRoot: String
    let compatibleTags: [String]
}

enum SentenceTense: String, CaseIterable, Identifiable {
    case present = "Hiện tại (-아/어요)"
    case past = "Đã làm (-았/었어요)"
    case want = "Muốn (-고 싶어요)"
    case request = "Hãy / Xin vui lòng (-(으)세요)"

    var id: String { rawValue }

    var vietnamesePrefix: String {
        switch self {
        case .present: return ""
        case .past: return "đã "
        case .want: return "muốn "
        case .request: return "hãy "
        }
    }
}

struct SavedSentence: Identifiable, Codable, Hashable {
    let id: UUID
    let korean: String
    let ipa: String
    let vietnamese: String
    let note: String
    let createdAt: Date

    init(id: UUID = UUID(), korean: String, ipa: String, vietnamese: String, note: String = "", createdAt: Date = Date()) {
        self.id = id
        self.korean = korean
        self.ipa = ipa
        self.vietnamese = vietnamese
        self.note = note
        self.createdAt = createdAt
    }
}

// MARK: - Daily Conversation & Drill Models

enum ConversationTopic: String, CaseIterable, Identifiable {
    case cafe = "Quán cà phê"
    case restaurant = "Nhà hàng"
    case shopping = "Mua sắm"
    case directions = "Hỏi đường"
    case introduce = "Làm quen"
    case emergency = "Cần giúp đỡ"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .cafe: return "cup.and.saucer.fill"
        case .restaurant: return "takeoutbag.and.cup.and.straw.fill"
        case .shopping: return "creditcard.fill"
        case .directions: return "map.fill"
        case .introduce: return "person.2.fill"
        case .emergency: return "exclamationmark.bubble.fill"
        }
    }
}

struct DailySentence: Identifiable, Hashable {
    let id: String
    let topic: ConversationTopic
    let korean: String
    let ipa: String
    let romanization: String
    let vietnamese: String
    let chunks: [String]
    let clozeMissingWord: String
    let clozePrompt: String
    let usageTip: String
}
