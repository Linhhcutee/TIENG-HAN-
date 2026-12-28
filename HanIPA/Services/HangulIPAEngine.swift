import Foundation

/// Engine chuyển đổi chữ Hangul tiếng Hàn sang phiên âm IPA và Romanization
/// Hỗ trợ tách âm tiết Unicode (초성 + 중성 + 종성), ghép âm, và các quy tắc biến âm phổ biến:
/// - Liên âm (연음): 한국어 -> [han.ɡu.ɡʌ]
/// - Mũi hóa (비음화): 감사합니다 -> [kam.sa.ham.ni.da]
/// - Trung hòa âm cuối (받침): ㅅ/ㅆ/ㅈ/ㅊ/ㅌ -> [t̚]
/// - Hữu thanh hóa giữa nguyên âm: ㄱ/ㄷ/ㅂ/ㅈ -> [ɡ/d/b/dʑ]
enum HangulIPAEngine {

    // 19 Choseong (Phụ âm đầu)
    static let choseongList: [String] = [
        "ㄱ", "ㄲ", "ㄴ", "ㄷ", "ㄸ", "ㄹ", "ㅁ", "ㅂ", "ㅃ", "ㅅ",
        "ㅆ", "ㅇ", "ㅈ", "ㅉ", "ㅊ", "ㅋ", "ㅌ", "ㅍ", "ㅎ"
    ]

    // 21 Jungseong (Nguyên âm)
    static let jungseongList: [String] = [
        "ㅏ", "ㅐ", "ㅑ", "ㅒ", "ㅓ", "ㅔ", "ㅕ", "ㅖ", "ㅗ", "ㅘ",
        "ㅙ", "ㅚ", "ㅛ", "ㅜ", "ㅝ", "ㅞ", "ㅟ", "ㅠ", "ㅡ", "ㅢ", "ㅣ"
    ]

    // 28 Jongseong (Phụ âm cuối / Batchim, index 0 = không có)
    static let jongseongList: [String] = [
        "", "ㄱ", "ㄲ", "ㄳ", "ㄴ", "ㄵ", "ㄶ", "ㄷ", "ㄹ", "ㄺ",
        "ㄻ", "ㄼ", "ㄽ", "ㄾ", "ㄿ", "ㅀ", "ㅁ", "ㅂ", "ㅄ", "ㅅ",
        "ㅆ", "ㅇ", "ㅈ", "ㅊ", "ㅋ", "ㅌ", "ㅍ", "ㅎ"
    ]

    // Bảng IPA cơ bản cho phụ âm đầu (ở đầu từ / không hữu thanh)
    private static let initialIPA: [String] = [
        "k", "k͈", "n", "t", "t͈", "ɾ", "m", "p", "p͈", "s",
        "s͈", "", "tɕ", "tɕ͈", "tɕʰ", "kʰ", "tʰ", "pʰ", "h"
    ]

    // Bảng IPA cho phụ âm đầu khi nằm giữa các âm hữu thanh
    private static let voicedInitialIPA: [String] = [
        "ɡ", "k͈", "n", "d", "t͈", "ɾ", "m", "b", "p͈", "s",
        "s͈", "", "dʑ", "tɕ͈", "tɕʰ", "kʰ", "tʰ", "pʰ", "ɦ"
    ]

    // Bảng IPA cho nguyên âm
    private static let vowelIPA: [String] = [
        "a", "ɛ", "ja", "jɛ", "ʌ", "e", "jʌ", "je", "o", "wa",
        "wɛ", "we", "jo", "u", "wʌ", "we", "wi", "ju", "ɯ", "ɰi", "i"
    ]

    // Bảng IPA cho phụ âm cuối (Batchim)
    private static let finalIPA: [String] = [
        "", "k̚", "k̚", "k̚", "n", "n", "n", "t̚", "l", "k̚",
        "m", "l", "l", "l", "p̚", "l", "m", "p̚", "p̚", "t̚",
        "t̚", "ŋ", "t̚", "t̚", "k̚", "t̚", "p̚", "t̚"
    ]

    // Romanization đơn giản cho người mới làm quen
    private static let initialRom: [String] = [
        "g", "kk", "n", "d", "tt", "r", "m", "b", "pp", "s",
        "ss", "", "j", "jj", "ch", "k", "t", "p", "h"
    ]

    private static let vowelRom: [String] = [
        "a", "ae", "ya", "yae", "eo", "e", "yeo", "ye", "o", "wa",
        "wae", "oe", "yo", "u", "wo", "we", "wi", "yu", "eu", "ui", "i"
    ]

    private static let finalRom: [String] = [
        "", "k", "k", "k", "n", "n", "n", "t", "l", "k",
        "m", "l", "l", "l", "p", "l", "m", "p", "p", "t",
        "t", "ng", "t", "t", "k", "t", "p", "t"
    ]

    struct SyllableParts {
        var cho: Int
        var jung: Int
        var jong: Int
    }

    /// Ghép Jamo (phụ âm đầu + nguyên âm + phụ âm cuối) thành 1 chữ Hangul hoàn chỉnh
    static func composeSyllable(choIndex: Int, jungIndex: Int, jongIndex: Int = 0) -> String {
        guard choIndex >= 0, choIndex < 19,
              jungIndex >= 0, jungIndex < 21,
              jongIndex >= 0, jongIndex < 28 else {
            return ""
        }
        let scalarValue = 0xAC00 + (choIndex * 21 * 28) + (jungIndex * 28) + jongIndex
        guard let scalar = UnicodeScalar(scalarValue) else { return "" }
        return String(scalar)
    }

    /// Tách 1 ký tự Hangul thành các chỉ số (cho, jung, jong)
    static func decompose(_ scalar: UnicodeScalar) -> SyllableParts? {
        let code = Int(scalar.value)
        guard code >= 0xAC00, code <= 0xD7A3 else { return nil }
        let offset = code - 0xAC00
        let cho = offset / (21 * 28)
        let jung = (offset % (21 * 28)) / 28
        let jong = offset % 28
        return SyllableParts(cho: cho, jung: jung, jong: jong)
    }

    /// Chuyển cả từ hoặc câu tiếng Hàn sang IPA `[...]`
    static func toIPA(_ text: String) -> String {
        let words = text.split(separator: " ", omittingEmptySubsequences: true)
        let convertedWords = words.map { convertWordToIPA(String($0)) }
        return "[\(convertedWords.joined(separator: " "))]"
    }

    /// Chuyển cả từ hoặc câu tiếng Hàn sang Romanization
    static func toRomanization(_ text: String) -> String {
        let words = text.split(separator: " ", omittingEmptySubsequences: true)
        let convertedWords = words.map { convertWordToRomanization(String($0)) }
        return convertedWords.joined(separator: " ")
    }

    // MARK: - Word-level Phonological Rules

    private static func convertWordToIPA(_ word: String) -> String {
        var syllables: [SyllableParts?] = []
        var rawChars: [Character] = []

        for ch in word {
            rawChars.append(ch)
            if let scalar = ch.unicodeScalars.first, ch.unicodeScalars.count == 1 {
                syllables.append(decompose(scalar))
            } else {
                syllables.append(nil)
            }
        }

        // Áp dụng quy tắc biến âm trên bản sao
        var working = syllables
        for i in 0..<(working.count - 1) {
            guard var curr = working[i], var next = working[i + 1] else { continue }

            // 1. Liên âm (연음): Batchim đơn + ㅇ (index 11) ở âm tiết sau -> đẩy batchim lên làm phụ âm đầu
            if curr.jong != 0 && curr.jong != 21 /* ㅇ */ && next.cho == 11 /* ㅇ */ {
                if let mappedCho = jongToChoMap[curr.jong] {
                    next.cho = mappedCho
                    curr.jong = 0
                    working[i] = curr
                    working[i + 1] = next
                    continue
                }
            }

            // 2. Mũi hóa (비음화): ㅂ/ㅍ(17,26) + ㄴ/ㅁ(2,6) -> ㅁ(16) + ㄴ/ㅁ
            if (curr.jong == 17 || curr.jong == 26) && (next.cho == 2 || next.cho == 6) {
                curr.jong = 16 // ㅁ
                working[i] = curr
                continue
            }

            // ㄱ/ㄲ/ㅋ(1,2,24) + ㄴ/ㅁ(2,6) -> ㅇ(21) + ㄴ/ㅁ
            if (curr.jong == 1 || curr.jong == 2 || curr.jong == 24) && (next.cho == 2 || next.cho == 6) {
                curr.jong = 21 // ㅇ
                working[i] = curr
                continue
            }

            // ㄷ/ㅅ/ㅆ/ㅈ/ㅊ/ㅌ(7,19,20,22,23,25) + ㄴ/ㅁ(2,6) -> ㄴ(4) + ㄴ/ㅁ
            if [7, 19, 20, 22, 23, 25].contains(curr.jong) && (next.cho == 2 || next.cho == 6) {
                curr.jong = 4 // ㄴ
                working[i] = curr
                continue
            }

            // 3. Lưu âm hóa: ㄴ(4) + ㄹ(5) hoặc ㄹ(8) + ㄴ(2) -> [l.l]
            if curr.jong == 4 && next.cho == 5 {
                curr.jong = 8
                working[i] = curr
                continue
            }
            if curr.jong == 8 && next.cho == 2 {
                next.cho = 5
                working[i + 1] = next
                continue
            }
        }

        var resultParts: [String] = []
        for i in 0..<working.count {
            guard let part = working[i] else {
                // Giữ nguyên dấu câu nếu có
                let ch = String(rawChars[i])
                if !ch.trimmingCharacters(in: .punctuationCharacters).isEmpty || ch == "?" || ch == "!" {
                    if let last = resultParts.last {
                        resultParts[resultParts.count - 1] = last + ch
                    }
                }
                continue
            }

            // Kiểm tra điều kiện hữu thanh hóa phụ âm đầu (sau nguyên âm hoặc ㄴ,ㄹ,ㅁ,ㅇ)
            let isVoicedContext: Bool = {
                guard i > 0, let prev = working[i - 1] else { return false }
                let voicedJongs = [0, 4, 8, 16, 21] // không batchim, ㄴ, ㄹ, ㅁ, ㅇ
                return voicedJongs.contains(prev.jong)
            }()

            let cIPA = isVoicedContext ? voicedInitialIPA[part.cho] : initialIPA[part.cho]
            let vIPA = vowelIPA[part.jung]
            var fIPA = finalIPA[part.jong]

            // Nếu ㄹ nằm giữa 2 âm tiết (ㄹ + ㅇ đã được liên âm ở trên, hoặc ㄹ batchim + ㄹ)
            if part.jong == 8 && i + 1 < working.count, let next = working[i + 1], next.cho == 5 {
                fIPA = "l"
            }

            resultParts.append(cIPA + vIPA + fIPA)
        }

        return resultParts.joined(separator: ".")
    }

    private static func convertWordToRomanization(_ word: String) -> String {
        var result: [String] = []
        for ch in word {
            if let scalar = ch.unicodeScalars.first, ch.unicodeScalars.count == 1,
               let part = decompose(scalar) {
                let c = initialRom[part.cho]
                let v = vowelRom[part.jung]
                let f = finalRom[part.jong]
                result.append(c + v + f)
            } else {
                result.append(String(ch))
            }
        }
        return result.joined(separator: "-")
            .replacingOccurrences(of: "-?", with: "?")
            .replacingOccurrences(of: "-!", with: "!")
            .replacingOccurrences(of: "-.", with: ".")
    }

    // Map Jongseong index -> Choseong index khi liên âm
    private static let jongToChoMap: [Int: Int] = [
        1: 0,   // ㄱ -> ㄱ
        2: 1,   // ㄲ -> ㄲ
        4: 2,   // ㄴ -> ㄴ
        7: 3,   // ㄷ -> ㄷ
        8: 5,   // ㄹ -> ㄹ
        16: 6,  // ㅁ -> ㅁ
        17: 7,  // ㅂ -> ㅂ
        19: 9,  // ㅅ -> ㅅ
        20: 10, // ㅆ -> ㅆ
        22: 12, // ㅈ -> ㅈ
        23: 14, // ㅊ -> ㅊ
        24: 15, // ㅋ -> ㅋ
        25: 16, // ㅌ -> ㅌ
        26: 17, // ㅍ -> ㅍ
        27: 18  // ㅎ -> ㅎ
    ]
}
