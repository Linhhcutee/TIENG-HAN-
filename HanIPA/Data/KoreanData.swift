import Foundation

enum KoreanData {

    // MARK: - 1. Bảng chữ cái & IPA tiếng Hàn (40 âm)

    static let ipaCharacters: [IPACharacter] = [
        // 14 Phụ âm cơ bản
        IPACharacter(
            id: "c_g", hangul: "ㄱ", name: "Giyeok (기역)", ipa: "[k ~ ɡ]", romanization: "g / k",
            category: .basicConsonant,
            vietnameseTip: "Đầu từ đọc nhẹ giữa 'c/k' và 'g' (không bật hơi). Giữa 2 nguyên âm đọc như 'g' nhẹ.",
            mouthPosition: "Cuống lưỡi chạm vòm mềm rồi thả nhẹ, không đẩy luồng hơi mạnh.",
            exampleWord: "가방", exampleIPA: "[ka.baŋ]", exampleMeaning: "Cái cặp / túi xách"
        ),
        IPACharacter(
            id: "c_n", hangul: "ㄴ", name: "Nieun (니은)", ipa: "[n]", romanization: "n",
            category: .basicConsonant,
            vietnameseTip: "Giống hệt âm 'n' trong tiếng Việt (như 'nam', 'nước').",
            mouthPosition: "Đầu lưỡi chạm nhẹ vào lợi trên, hơi thoát qua mũi.",
            exampleWord: "나라", exampleIPA: "[na.ɾa]", exampleMeaning: "Đất nước"
        ),
        IPACharacter(
            id: "c_d", hangul: "ㄷ", name: "Digeut (디귿)", ipa: "[t ~ d]", romanization: "d / t",
            category: .basicConsonant,
            vietnameseTip: "Đầu từ đọc nhẹ giữa 't' và 'đ' (không bật hơi). Giữa 2 nguyên âm đọc như 'đ' nhẹ.",
            mouthPosition: "Đầu lưỡi chạm chân răng trên, không bật hơi mạnh như 'th'.",
            exampleWord: "다리", exampleIPA: "[ta.ɾi]", exampleMeaning: "Cái chân / cây cầu"
        ),
        IPACharacter(
            id: "c_r", hangul: "ㄹ", name: "Rieul (리을)", ipa: "[ɾ ~ l]", romanization: "r / l",
            category: .basicConsonant,
            vietnameseTip: "Đầu/giữa từ đọc lướt nhẹ như 'r' (1 nhịp lưỡi, gần giống 'l/r' nhẹ). Cuối từ (batchim) đọc như 'l' uốn lưỡi.",
            mouthPosition: "Đầu lưỡi chạm nhanh 1 lần vào lợi trên rồi thả ra.",
            exampleWord: "라면", exampleIPA: "[ɾa.mjʌn]", exampleMeaning: "Mì gói"
        ),
        IPACharacter(
            id: "c_m", hangul: "ㅁ", name: "Mieum (미음)", ipa: "[m]", romanization: "m",
            category: .basicConsonant,
            vietnameseTip: "Giống hệt âm 'm' trong tiếng Việt.",
            mouthPosition: "Hai môi khép nhẹ, âm thoát qua mũi.",
            exampleWord: "마음", exampleIPA: "[ma.ɯm]", exampleMeaning: "Tấm lòng / trái tim"
        ),
        IPACharacter(
            id: "c_b", hangul: "ㅂ", name: "Bieup (비읍)", ipa: "[p ~ b]", romanization: "b / p",
            category: .basicConsonant,
            vietnameseTip: "Đầu từ đọc nhẹ giữa 'p' và 'b'. Giữa nguyên âm đọc như 'b'.",
            mouthPosition: "Hai môi mím lại rồi mở nhẹ, không bật hơi mạnh.",
            exampleWord: "바다", exampleIPA: "[pa.da]", exampleMeaning: "Biển"
        ),
        IPACharacter(
            id: "c_s", hangul: "ㅅ", name: "Siot (시옷)", ipa: "[s ~ ɕ]", romanization: "s / sh",
            category: .basicConsonant,
            vietnameseTip: "Đọc như 'x/s' nhẹ tiếng Việt. Trước 'ㅣ/ㅑ/ㅕ/ㅛ/ㅠ' đọc mềm thành 'sh' [ɕ].",
            mouthPosition: "Đầu lưỡi gần răng trên, luồng hơi xì nhẹ qua khe răng.",
            exampleWord: "사랑", exampleIPA: "[sa.ɾaŋ]", exampleMeaning: "Tình yêu"
        ),
        IPACharacter(
            id: "c_ng", hangul: "ㅇ", name: "Ieung (이응)", ipa: "[∅ / ŋ]", romanization: "- / ng",
            category: .basicConsonant,
            vietnameseTip: "Đứng đầu âm tiết thì CÂM (chỉ giữ chỗ cho nguyên âm). Đứng cuối (batchim) đọc là 'ng' [ŋ].",
            mouthPosition: "Đầu từ: mở thẳng nguyên âm. Cuối từ: cuống lưỡi nâng lên tạo âm 'ng'.",
            exampleWord: "안녕", exampleIPA: "[an.njʌŋ]", exampleMeaning: "Xin chào / bình an"
        ),
        IPACharacter(
            id: "c_j", hangul: "ㅈ", name: "Jieut (지읒)", ipa: "[tɕ ~ dʑ]", romanization: "j",
            category: .basicConsonant,
            vietnameseTip: "Gần giống âm 'ch' nhẹ trong tiếng Việt (không bật hơi). Giữa từ đọc hơi giống 'd/j'.",
            mouthPosition: "Mặt lưỡi nâng chạm vòm cứng, thả nhẹ không đẩy hơi mạnh.",
            exampleWord: "자다", exampleIPA: "[tɕa.da]", exampleMeaning: "Ngủ"
        ),
        IPACharacter(
            id: "c_ch", hangul: "ㅊ", name: "Chieut (치읓)", ipa: "[tɕʰ]", romanization: "ch",
            category: .basicConsonant,
            vietnameseTip: "Giống 'ㅈ' nhưng BẬT HƠI MẠNH. Đặt tay trước miệng phải thấy luồng gió phả ra.",
            mouthPosition: "Mặt lưỡi chạm vòm cứng rồi bật hơi mạnh ra ngoài.",
            exampleWord: "친구", exampleIPA: "[tɕʰin.ɡu]", exampleMeaning: "Bạn bè"
        ),
        IPACharacter(
            id: "c_k", hangul: "ㅋ", name: "Kieuk (키읔)", ipa: "[kʰ]", romanization: "k",
            category: .basicConsonant,
            vietnameseTip: "Giống 'ㄱ' nhưng BẬT HƠI MẠNH (như 'kh' trong tiếng Anh 'key').",
            mouthPosition: "Cuống lưỡi chặn hơi ở vòm mềm rồi bật mạnh luồng hơi.",
            exampleWord: "커피", exampleIPA: "[kʰʌ.pʰi]", exampleMeaning: "Cà phê"
        ),
        IPACharacter(
            id: "c_t", hangul: "ㅌ", name: "Tieut (티읕)", ipa: "[tʰ]", romanization: "t",
            category: .basicConsonant,
            vietnameseTip: "Giống âm 'th' tiếng Việt nhưng bật hơi sắc và gọn hơn.",
            mouthPosition: "Đầu lưỡi chạm chân răng trên và bật luồng hơi mạnh.",
            exampleWord: "토요일", exampleIPA: "[tʰo.jo.il]", exampleMeaning: "Thứ Bảy"
        ),
        IPACharacter(
            id: "c_p", hangul: "ㅍ", name: "Pieup (피읖)", ipa: "[pʰ]", romanization: "p",
            category: .basicConsonant,
            vietnameseTip: "Giống 'p' bật hơi mạnh (như 'p' trong tiếng Anh 'pen').",
            mouthPosition: "Hai môi mím chặt rồi bật mạnh luồng hơi ra ngoài.",
            exampleWord: "포도", exampleIPA: "[pʰo.do]", exampleMeaning: "Quả nho"
        ),
        IPACharacter(
            id: "c_h", hangul: "ㅎ", name: "Hieut (히읗)", ipa: "[h]", romanization: "h",
            category: .basicConsonant,
            vietnameseTip: "Giống âm 'h' trong tiếng Việt. Ở giữa từ đôi khi đọc rất nhẹ hoặc lướt.",
            mouthPosition: "Mở thanh quản, đẩy nhẹ hơi ấm từ cổ họng.",
            exampleWord: "하늘", exampleIPA: "[ha.nɯl]", exampleMeaning: "Bầu trời"
        ),

        // 5 Phụ âm căng
        IPACharacter(
            id: "dc_kk", hangul: "ㄲ", name: "Ssang-giyeok (쌍기역)", ipa: "[k͈]", romanization: "kk",
            category: .doubleConsonant,
            vietnameseTip: "Căng cơ họng, đọc dứt khoát như 'c' nặng, KHÔNG bật hơi, cao độ hơi lên.",
            mouthPosition: "Nén hơi ở cuống lưỡi, thả gọn và căng dây thanh.",
            exampleWord: "꽃", exampleIPA: "[k͈ot̚]", exampleMeaning: "Bông hoa"
        ),
        IPACharacter(
            id: "dc_tt", hangul: "ㄸ", name: "Ssang-digeut (쌍디귿)", ipa: "[t͈]", romanization: "tt",
            category: .doubleConsonant,
            vietnameseTip: "Đọc căng và chắc gần giống 't' không bật hơi trong tiếng Việt ('tốt').",
            mouthPosition: "Đầu lưỡi ấn chắc vào chân răng trên, không bật hơi.",
            exampleWord: "딸기", exampleIPA: "[t͈al.ɡi]", exampleMeaning: "Quả dâu tây"
        ),
        IPACharacter(
            id: "dc_pp", hangul: "ㅃ", name: "Ssang-bieup (쌍비읍)", ipa: "[p͈]", romanization: "pp",
            category: .doubleConsonant,
            vietnameseTip: "Mím chặt hai môi rồi mở dứt khoát, KHÔNG bật hơi.",
            mouthPosition: "Hai môi ép chặt, căng cơ môi khi phát âm.",
            exampleWord: "빵", exampleIPA: "[p͈aŋ]", exampleMeaning: "Bánh mì"
        ),
        IPACharacter(
            id: "dc_ss", hangul: "ㅆ", name: "Ssang-siot (쌍시옷)", ipa: "[s͈]", romanization: "ss",
            category: .doubleConsonant,
            vietnameseTip: "Đọc âm 'x/s' sắc, mạnh và căng hơn 'ㅅ' rõ rệt.",
            mouthPosition: "Lưỡi ép gần vòm lợi, đẩy hơi sắc và gọn.",
            exampleWord: "쓰다", exampleIPA: "[s͈ɯ.da]", exampleMeaning: "Viết / đắng / dùng"
        ),
        IPACharacter(
            id: "dc_jj", hangul: "ㅉ", name: "Ssang-jieut (쌍지읒)", ipa: "[tɕ͈]", romanization: "jj",
            category: .doubleConsonant,
            vietnameseTip: "Đọc căng, dứt khoát như 'ch' nặng không bật hơi.",
            mouthPosition: "Mặt lưỡi ép chặt vòm cứng rồi bật âm căng.",
            exampleWord: "짜다", exampleIPA: "[tɕ͈a.da]", exampleMeaning: "Mặn"
        ),

        // 10 Nguyên âm cơ bản
        IPACharacter(
            id: "v_a", hangul: "ㅏ", name: "A (아)", ipa: "[a]", romanization: "a",
            category: .basicVowel,
            vietnameseTip: "Giống hệt âm 'a' trong tiếng Việt.",
            mouthPosition: "Mở miệng rộng tự nhiên, lưỡi hạ thấp.",
            exampleWord: "아이", exampleIPA: "[a.i]", exampleMeaning: "Em bé"
        ),
        IPACharacter(
            id: "v_ya", hangul: "ㅑ", name: "Ya (야)", ipa: "[ja]", romanization: "ya",
            category: .basicVowel,
            vietnameseTip: "Đọc nhanh 'i + a' thành 'ya/da' (như 'da' miền Nam).",
            mouthPosition: "Lưỡi bắt đầu ở vị trí 'i' rồi mở nhanh sang 'a'.",
            exampleWord: "야구", exampleIPA: "[ja.ɡu]", exampleMeaning: "Bóng chày"
        ),
        IPACharacter(
            id: "v_eo", hangul: "ㅓ", name: "Eo (어)", ipa: "[ʌ]", romanization: "eo",
            category: .basicVowel,
            vietnameseTip: "Âm giữa 'ơ' và 'o': mở miệng rộng như 'o' nhưng không tròn môi, phát âm 'ơ'.",
            mouthPosition: "Môi thả lỏng không chu tròn, hàm hạ nhẹ hơn 'ㅏ'.",
            exampleWord: "어머니", exampleIPA: "[ʌ.mʌ.ni]", exampleMeaning: "Mẹ"
        ),
        IPACharacter(
            id: "v_yeo", hangul: "ㅕ", name: "Yeo (여)", ipa: "[jʌ]", romanization: "yeo",
            category: .basicVowel,
            vietnameseTip: "Ghép nhanh 'i + ㅓ' (giữa 'dơ' và 'do').",
            mouthPosition: "Lướt nhanh từ 'i' sang khẩu hình 'ㅓ' thả lỏng.",
            exampleWord: "여름", exampleIPA: "[jʌ.ɾɯm]", exampleMeaning: "Mùa hè"
        ),
        IPACharacter(
            id: "v_o", hangul: "ㅗ", name: "O (오)", ipa: "[o]", romanization: "o",
            category: .basicVowel,
            vietnameseTip: "Giống âm 'ô' trong tiếng Việt nhưng tròn môi hơn một chút.",
            mouthPosition: "Môi chu tròn nhỏ, lưỡi hơi lùi về sau.",
            exampleWord: "오늘", exampleIPA: "[o.nɯl]", exampleMeaning: "Hôm nay"
        ),
        IPACharacter(
            id: "v_yo", hangul: "ㅛ", name: "Yo (요)", ipa: "[jo]", romanization: "yo",
            category: .basicVowel,
            vietnameseTip: "Ghép nhanh 'i + ô' (như 'yô').",
            mouthPosition: "Lướt từ 'i' sang môi chu tròn 'ㅗ'.",
            exampleWord: "요리", exampleIPA: "[jo.ɾi]", exampleMeaning: "Nấu ăn"
        ),
        IPACharacter(
            id: "v_u", hangul: "ㅜ", name: "U (우)", ipa: "[u]", romanization: "u",
            category: .basicVowel,
            vietnameseTip: "Giống âm 'u' tiếng Việt, chu môi gọn.",
            mouthPosition: "Môi chu tròn nhỏ ra phía trước.",
            exampleWord: "우유", exampleIPA: "[u.ju]", exampleMeaning: "Sữa tươi"
        ),
        IPACharacter(
            id: "v_yu", hangul: "ㅠ", name: "Yu (유)", ipa: "[ju]", romanization: "yu",
            category: .basicVowel,
            vietnameseTip: "Ghép nhanh 'i + u' (như 'iu' trong 'yêu').",
            mouthPosition: "Lướt từ 'i' sang chu môi 'ㅜ'.",
            exampleWord: "유리", exampleIPA: "[ju.ɾi]", exampleMeaning: "Thủy tinh / kính"
        ),
        IPACharacter(
            id: "v_eu", hangul: "ㅡ", name: "Eu (으)", ipa: "[ɯ]", romanization: "eu",
            category: .basicVowel,
            vietnameseTip: "Giống âm 'ư' tiếng Việt, kéo nhẹ khóe miệng sang hai bên (không chu môi).",
            mouthPosition: "Răng gần khép, khóe miệng dẹt ngang, lưỡi kéo về sau.",
            exampleWord: "음악", exampleIPA: "[ɯ.mak̚]", exampleMeaning: "Âm nhạc"
        ),
        IPACharacter(
            id: "v_i", hangul: "ㅣ", name: "I (이)", ipa: "[i]", romanization: "i",
            category: .basicVowel,
            vietnameseTip: "Giống hệt âm 'i' trong tiếng Việt.",
            mouthPosition: "Khóe miệng mở ngang nhẹ, mặt lưỡi nâng cao.",
            exampleWord: "이름", exampleIPA: "[i.ɾɯm]", exampleMeaning: "Tên"
        ),

        // 11 Nguyên âm ghép
        IPACharacter(
            id: "cv_ae", hangul: "ㅐ", name: "Ae (애)", ipa: "[ɛ]", romanization: "ae",
            category: .compoundVowel,
            vietnameseTip: "Đọc gần giống 'e' mở rộng miệng trong tiếng Việt.",
            mouthPosition: "Mở miệng rộng hơn 'ㅔ', lưỡi hạ thấp hơn.",
            exampleWord: "개", exampleIPA: "[kɛ]", exampleMeaning: "Con chó"
        ),
        IPACharacter(
            id: "cv_e", hangul: "ㅔ", name: "E (에)", ipa: "[e]", romanization: "e",
            category: .compoundVowel,
            vietnameseTip: "Giống âm 'ê' trong tiếng Việt (trong giao tiếp hiện đại gần giống ㅐ).",
            mouthPosition: "Miệng mở vừa, lưỡi cao hơn 'ㅐ' một chút.",
            exampleWord: "세계", exampleIPA: "[se.ɡje]", exampleMeaning: "Thế giới"
        ),
        IPACharacter(
            id: "cv_wa", hangul: "ㅘ", name: "Wa (와)", ipa: "[wa]", romanization: "wa",
            category: .compoundVowel,
            vietnameseTip: "Ghép nhanh 'ô + a' thành 'oa' (như 'hoa').",
            mouthPosition: "Chu môi 'ㅗ' rồi mở rộng ngay sang 'ㅏ'.",
            exampleWord: "과일", exampleIPA: "[kwa.il]", exampleMeaning: "Hoa quả"
        ),
        IPACharacter(
            id: "cv_wo", hangul: "ㅝ", name: "Wo (워)", ipa: "[wʌ]", romanization: "wo",
            category: .compoundVowel,
            vietnameseTip: "Ghép nhanh 'u + ơ' thành 'uơ' (như 'quơ').",
            mouthPosition: "Chu môi 'ㅜ' rồi thả lỏng sang 'ㅓ'.",
            exampleWord: "원", exampleIPA: "[wʌn]", exampleMeaning: "Đồng Won (tiền Hàn)"
        ),
        IPACharacter(
            id: "cv_wi", hangul: "ㅟ", name: "Wi (위)", ipa: "[wi]", romanization: "wi",
            category: .compoundVowel,
            vietnameseTip: "Ghép nhanh 'u + i' thành 'uy'.",
            mouthPosition: "Chu môi 'ㅜ' rồi kéo ngang nhanh sang 'ㅣ'.",
            exampleWord: "위", exampleIPA: "[wi]", exampleMeaning: "Phía trên / dạ dày"
        ),
        IPACharacter(
            id: "cv_ui", hangul: "ㅢ", name: "Ui (의)", ipa: "[ɰi]", romanization: "ui",
            category: .compoundVowel,
            vietnameseTip: "Ghép nhanh 'ư + i' thành 'ưi'. Khi làm sở hữu cách ('của') thường đọc là 'ê' [e].",
            mouthPosition: "Bắt đầu ở khẩu hình 'ㅡ' dẹt rồi trượt nhanh sang 'ㅣ'.",
            exampleWord: "의사", exampleIPA: "[ɰi.sa]", exampleMeaning: "Bác sĩ"
        )
    ]

    // MARK: - 2. Từ vựng giao tiếp hàng ngày (42 từ kèm Mẹo nhớ & Câu ví dụ)

    static let vocabulary: [VocabWord] = [
        // Chào hỏi
        VocabWord(
            id: "v_hello", hangul: "안녕하세요", ipa: "[an.njʌŋ.ha.se.jo]", romanization: "an-nyeong-ha-se-yo",
            meaning: "Xin chào (lịch sự)", partOfSpeech: "Cụm chào hỏi", topic: .greetings,
            memoryHook: "안녕 (bình an) + 하세요 (xin hãy) = Chúc bạn bình an -> Xin chào!",
            exampleKorean: "안녕하세요, 저는 민수예요.", exampleIPA: "[an.njʌŋ.ha.se.jo, tɕʌ.nɯn min.su.je.jo]",
            exampleMeaning: "Xin chào, tôi là Minsu."
        ),
        VocabWord(
            id: "v_thanks", hangul: "감사합니다", ipa: "[kam.sa.ham.ni.da]", romanization: "gam-sa-ham-ni-da",
            meaning: "Cảm ơn nhiều", partOfSpeech: "Cụm cảm ơn", topic: .greetings,
            memoryHook: "Âm Hán-Hàn: 감사 (Cảm tạ) + 합니다. Lưu ý 'ㅂ+ㄴ' biến âm thành [mn]!",
            exampleKorean: "도와주셔서 감사합니다.", exampleIPA: "[to.wa.dʑu.ɕʌ.sʌ kam.sa.ham.ni.da]",
            exampleMeaning: "Cảm ơn vì đã giúp đỡ tôi."
        ),
        VocabWord(
            id: "v_sorry", hangul: "죄송합니다", ipa: "[tɕwe.soŋ.ham.ni.da]", romanization: "joe-song-ham-ni-da",
            meaning: "Tôi xin lỗi (trang trọng)", partOfSpeech: "Cụm xin lỗi", topic: .greetings,
            memoryHook: "죄송 (Tội tụng/lỗi) + 합니다. Dùng với người lớn hoặc người lạ.",
            exampleKorean: "늦어서 죄송합니다.", exampleIPA: "[nɯ.dʑʌ.sʌ tɕwe.soŋ.ham.ni.da]",
            exampleMeaning: "Xin lỗi vì tôi đến muộn."
        ),
        VocabWord(
            id: "v_yes", hangul: "네", ipa: "[ne]", romanization: "ne",
            meaning: "Vâng / Dạ / Đúng rồi", partOfSpeech: "Thán từ", topic: .greetings,
            memoryHook: "Ngắn gọn, đọc giống 'nê' nhẹ. Dùng để đáp lại hoặc đồng ý.",
            exampleKorean: "네, 알겠습니다.", exampleIPA: "[ne, al.ɡet̚.s͈ɯm.ni.da]",
            exampleMeaning: "Vâng, tôi hiểu rồi ạ."
        ),
        VocabWord(
            id: "v_no", hangul: "아니요", ipa: "[a.ni.jo]", romanization: "a-ni-yo",
            meaning: "Không / Không phải", partOfSpeech: "Thán từ", topic: .greetings,
            memoryHook: "Nhớ cụm 'À ni dô' -> Không đâu!",
            exampleKorean: "아니요, 괜찮아요.", exampleIPA: "[a.ni.jo, kwɛn.tɕʰa.na.jo]",
            exampleMeaning: "Không, tôi ổn / không sao đâu."
        ),
        VocabWord(
            id: "v_nice", hangul: "반갑습니다", ipa: "[pan.ɡap̚.s͈ɯm.ni.da]", romanization: "ban-gap-seum-ni-da",
            meaning: "Rất vui được gặp bạn", partOfSpeech: "Cụm chào hỏi", topic: .greetings,
            memoryHook: "반갑다 (vui mừng khi gặp) + 습니다.",
            exampleKorean: "만나서 반갑습니다!", exampleIPA: "[man.na.sʌ pan.ɡap̚.s͈ɯm.ni.da]",
            exampleMeaning: "Rất vui được gặp bạn!"
        ),

        // Ăn uống
        VocabWord(
            id: "v_coffee", hangul: "커피", ipa: "[kʰʌ.pʰi]", romanization: "keo-pi",
            meaning: "Cà phê", partOfSpeech: "Danh từ", topic: .food,
            memoryHook: "Phiên âm trực tiếp từ 'Coffee' với 2 âm bật hơi ㅋ [kʰ] và ㅍ [pʰ].",
            exampleKorean: "아이스 커피 한 잔 주세요.", exampleIPA: "[a.i.sɯ kʰʌ.pʰi han tɕan tɕu.se.jo]",
            exampleMeaning: "Cho tôi 1 ly cà phê đá."
        ),
        VocabWord(
            id: "v_water", hangul: "물", ipa: "[mul]", romanization: "mul",
            meaning: "Nước", partOfSpeech: "Danh từ", topic: .food,
            memoryHook: "Đọc như 'mul' (môi tròn nhẹ + uốn lưỡi chữ L ở cuối).",
            exampleKorean: "물 좀 주세요.", exampleIPA: "[mul tɕom tɕu.se.jo]",
            exampleMeaning: "Làm ơn cho tôi xin chút nước."
        ),
        VocabWord(
            id: "v_rice", hangul: "밥", ipa: "[pap̚]", romanization: "bap",
            meaning: "Cơm / Bữa ăn", partOfSpeech: "Danh từ", topic: .food,
            memoryHook: "Âm cuối ㅂ [p̚] khép môi lại, không bật hơi ra.",
            exampleKorean: "밥을 먹었어요?", exampleIPA: "[pa.bɯl mʌ.ɡʌ.s͈ʌ.jo]",
            exampleMeaning: "Bạn đã ăn cơm chưa?"
        ),
        VocabWord(
            id: "v_delicious", hangul: "맛있어요", ipa: "[ma.ɕi.s͈ʌ.jo]", romanization: "ma-si-sseo-yo",
            meaning: "Ngon quá", partOfSpeech: "Tính từ", topic: .food,
            memoryHook: "맛 (vị) + 있어요 (có) = Có vị -> Ngon!",
            exampleKorean: "이 음식이 정말 맛있어요!", exampleIPA: "[i ɯm.ɕi.ɡi tɕʌŋ.mal ma.ɕi.s͈ʌ.jo]",
            exampleMeaning: "Món ăn này thật sự rất ngon!"
        ),
        VocabWord(
            id: "v_menu", hangul: "메뉴", ipa: "[me.nju]", romanization: "me-nyu",
            meaning: "Thực đơn (Menu)", partOfSpeech: "Danh từ", topic: .food,
            memoryHook: "Phiên âm từ tiếng Anh 'Menu'.",
            exampleKorean: "메뉴 좀 보여주세요.", exampleIPA: "[me.nju tɕom po.jʌ.dʑu.se.jo]",
            exampleMeaning: "Cho tôi xem thực đơn với ạ."
        ),
        VocabWord(
            id: "v_spicy", hangul: "매워요", ipa: "[mɛ.wʌ.jo]", romanization: "mae-wo-yo",
            meaning: "Cay", partOfSpeech: "Tính từ", topic: .food,
            memoryHook: "Gốc từ 맵다 (cay) -> chia đuôi -어요 thành 매워요.",
            exampleKorean: "너무 매워요, 물 주세요.", exampleIPA: "[nʌ.mu mɛ.wʌ.jo, mul tɕu.se.jo]",
            exampleMeaning: "Cay quá, cho tôi xin nước."
        ),

        // Mua sắm
        VocabWord(
            id: "v_howmuch", hangul: "얼마예요", ipa: "[ʌl.ma.je.jo]", romanization: "eol-ma-ye-yo",
            meaning: "Bao nhiêu tiền ạ?", partOfSpeech: "Câu hỏi", topic: .shopping,
            memoryHook: "얼마 (bao nhiêu) + 예요 (là). Câu cửa miệng khi đi chợ/shop!",
            exampleKorean: "이거 얼마예요?", exampleIPA: "[i.ɡʌ ʌl.ma.je.jo]",
            exampleMeaning: "Cái này bao nhiêu tiền ạ?"
        ),
        VocabWord(
            id: "v_expensive", hangul: "비싸요", ipa: "[pi.s͈a.jo]", romanization: "bi-ssa-yo",
            meaning: "Đắt quá", partOfSpeech: "Tính từ", topic: .shopping,
            memoryHook: "Chữ ㅆ [s͈] đọc căng mạnh -> nhấn mạnh cảm giác 'đắt'!",
            exampleKorean: "조금 비싸요. 깎아 주세요.", exampleIPA: "[tɕo.ɡɯm pi.s͈a.jo. k͈a.k͈a tɕu.se.jo]",
            exampleMeaning: "Hơi đắt ạ. Giảm giá cho tôi chút đi."
        ),
        VocabWord(
            id: "v_cheap", hangul: "싸요", ipa: "[s͈a.jo]", romanization: "ssa-yo",
            meaning: "Rẻ", partOfSpeech: "Tính từ", topic: .shopping,
            memoryHook: "비싸요 (đắt) bỏ '비' đi thành 싸요 (rẻ)!",
            exampleKorean: "여기는 정말 싸요.", exampleIPA: "[jʌ.ɡi.nɯn tɕʌŋ.mal s͈a.jo]",
            exampleMeaning: "Ở đây thật sự rất rẻ."
        ),
        VocabWord(
            id: "v_card", hangul: "카드", ipa: "[kʰa.dɯ]", romanization: "ka-deu",
            meaning: "Thẻ (ngân hàng)", partOfSpeech: "Danh từ", topic: .shopping,
            memoryHook: "Phiên âm từ 'Card' -> 카 + 드.",
            exampleKorean: "카드로 계산할게요.", exampleIPA: "[kʰa.dɯ.ɾo ke.san.hal.k͈e.jo]",
            exampleMeaning: "Tôi sẽ thanh toán bằng thẻ."
        ),
        VocabWord(
            id: "v_clothes", hangul: "옷", ipa: "[ot̚]", romanization: "ot",
            meaning: "Quần áo", partOfSpeech: "Danh từ", topic: .shopping,
            memoryHook: "Batchim ㅅ ở cuối từ đọc thành âm đóng [t̚] (như 'ốt' khép lưỡi).",
            exampleKorean: "이 옷이 예뻐요.", exampleIPA: "[i o.ɕi je.p͈ʌ.jo]",
            exampleMeaning: "Bộ quần áo này đẹp quá."
        ),
        VocabWord(
            id: "v_bag", hangul: "가방", ipa: "[ka.baŋ]", romanization: "ga-bang",
            meaning: "Túi xách / Ba lô", partOfSpeech: "Danh từ", topic: .shopping,
            memoryHook: "Đọc gần giống 'ca-bang' -> cái túi đựng đồ.",
            exampleKorean: "새 가방을 샀어요.", exampleIPA: "[sɛ ka.baŋ.ɯl sa.s͈ʌ.jo]",
            exampleMeaning: "Tôi đã mua một chiếc túi mới."
        ),

        // Di chuyển
        VocabWord(
            id: "v_subway", hangul: "지하철", ipa: "[tɕi.ha.tɕʰʌl]", romanization: "ji-ha-cheol",
            meaning: "Tàu điện ngầm", partOfSpeech: "Danh từ", topic: .travel,
            memoryHook: "Âm Hán-Hàn: 지하 (Địa hạ / dưới đất) + 철 (Thiết / đường sắt).",
            exampleKorean: "지하철역이 어디예요?", exampleIPA: "[tɕi.ha.tɕʰʌ.ɾjʌ.ɡi ʌ.di.je.jo]",
            exampleMeaning: "Ga tàu điện ngầm ở đâu ạ?"
        ),
        VocabWord(
            id: "v_taxi", hangul: "택시", ipa: "[tʰɛk̚.ɕ͈i]", romanization: "taek-si",
            meaning: "Taxi", partOfSpeech: "Danh từ", topic: .travel,
            memoryHook: "Phiên âm từ 'Taxi'. Lưu ý ㅌ [tʰ] bật hơi.",
            exampleKorean: "택시를 타고 갈 거예요.", exampleIPA: "[tʰɛk̚.ɕ͈i.ɾɯl tʰa.ɡo kal k͈ʌ.je.jo]",
            exampleMeaning: "Tôi sẽ đi bằng taxi."
        ),
        VocabWord(
            id: "v_where", hangul: "어디", ipa: "[ʌ.di]", romanization: "eo-di",
            meaning: "Ở đâu", partOfSpeech: "Đại từ nghi vấn", topic: .travel,
            memoryHook: "Nhớ ngắn gọn: 'Ơ đi đâu?' -> 어디 (Ở đâu).",
            exampleKorean: "화장실이 어디예요?", exampleIPA: "[hwa.dʑaŋ.ɕi.ɾi ʌ.di.je.jo]",
            exampleMeaning: "Nhà vệ sinh ở đâu ạ?"
        ),
        VocabWord(
            id: "v_airport", hangul: "공항", ipa: "[koŋ.haŋ]", romanization: "gong-hang",
            meaning: "Sân bay", partOfSpeech: "Danh từ", topic: .travel,
            memoryHook: "Âm Hán-Hàn: 공 (Không / bầu trời) + 항 (Hàng / cảng) = Cảng hàng không.",
            exampleKorean: "공항에 가고 싶어요.", exampleIPA: "[koŋ.haŋ.e ka.ɡo ɕi.pʰʌ.jo]",
            exampleMeaning: "Tôi muốn đi đến sân bay."
        ),
        VocabWord(
            id: "v_right", hangul: "오른쪽", ipa: "[o.ɾɯn.tɕ͈ok̚]", romanization: "o-reun-jjok",
            meaning: "Bên phải", partOfSpeech: "Danh từ", topic: .travel,
            memoryHook: "오른 (phải) + 쪽 (phía/bên).",
            exampleKorean: "오른쪽으로 가세요.", exampleIPA: "[o.ɾɯn.tɕ͈o.ɡɯ.ɾo ka.se.jo]",
            exampleMeaning: "Hãy đi về phía bên phải."
        ),

        // Học & Làm
        VocabWord(
            id: "v_korean", hangul: "한국어", ipa: "[han.ɡu.ɡʌ]", romanization: "han-gu-geo",
            meaning: "Tiếng Hàn Quốc", partOfSpeech: "Danh từ", topic: .workStudy,
            memoryHook: "한국 (Hàn Quốc) + 어 (Ngữ / ngôn ngữ). Liên âm: 국 + 어 -> [ɡu.ɡʌ].",
            exampleKorean: "한국어를 공부해요.", exampleIPA: "[han.ɡu.ɡʌ.ɾɯl koŋ.bu.hɛ.jo]",
            exampleMeaning: "Tôi học tiếng Hàn."
        ),
        VocabWord(
            id: "v_study", hangul: "공부하다", ipa: "[koŋ.bu.ha.da]", romanization: "gong-bu-ha-da",
            meaning: "Học tập", partOfSpeech: "Động từ", topic: .workStudy,
            memoryHook: "Âm Hán-Hàn: 공부 (Công phu) + 하다 (làm) = Bỏ công sức ra học.",
            exampleKorean: "매일 한국어를 공부해요.", exampleIPA: "[mɛ.il han.ɡu.ɡʌ.ɾɯl koŋ.bu.hɛ.jo]",
            exampleMeaning: "Mỗi ngày tôi đều học tiếng Hàn."
        ),
        VocabWord(
            id: "v_company", hangul: "회사", ipa: "[hwe.sa]", romanization: "hoe-sa",
            meaning: "Công ty", partOfSpeech: "Danh từ", topic: .workStudy,
            memoryHook: "Âm Hán-Hàn: 회 (Hội) + 사 (Xã) = Công ty.",
            exampleKorean: "회사에 가요.", exampleIPA: "[hwe.sa.e ka.jo]",
            exampleMeaning: "Tôi đi đến công ty."
        ),
        VocabWord(
            id: "v_friend", hangul: "친구", ipa: "[tɕʰin.ɡu]", romanization: "chin-gu",
            meaning: "Bạn bè", partOfSpeech: "Danh từ", topic: .workStudy,
            memoryHook: "Âm Hán-Hàn: 친 (Thân) + 구 (Cựu) = Bạn thân thiết.",
            exampleKorean: "친구를 만나요.", exampleIPA: "[tɕʰin.ɡu.ɾɯl man.na.jo]",
            exampleMeaning: "Tôi gặp bạn."
        ),
        VocabWord(
            id: "v_book", hangul: "책", ipa: "[tɕʰɛk̚]", romanization: "chaek",
            meaning: "Quyển sách", partOfSpeech: "Danh từ", topic: .workStudy,
            memoryHook: "Âm Hán-Hàn: 책 (Sách). Đọc bật hơi ㅊ + âm cuối ㄱ đóng.",
            exampleKorean: "책을 읽어요.", exampleIPA: "[tɕʰɛ.ɡɯl il.ɡʌ.jo]",
            exampleMeaning: "Tôi đọc sách."
        ),

        // Sinh hoạt
        VocabWord(
            id: "v_today", hangul: "오늘", ipa: "[o.nɯl]", romanization: "o-neul",
            meaning: "Hôm nay", partOfSpeech: "Danh từ", topic: .dailyLife,
            memoryHook: "Đọc nhẹ 'ô-nưl' -> Hôm nay.",
            exampleKorean: "오늘 날씨가 좋아요.", exampleIPA: "[o.nɯl nal.ɕ͈i.ɡa tɕo.a.jo]",
            exampleMeaning: "Hôm nay thời tiết đẹp."
        ),
        VocabWord(
            id: "v_home", hangul: "집", ipa: "[tɕip̚]", romanization: "jip",
            meaning: "Nhà", partOfSpeech: "Danh từ", topic: .dailyLife,
            memoryHook: "Ngắn gọn 1 âm tiết, khép môi ở cuối [p̚].",
            exampleKorean: "집에 가고 싶어요.", exampleIPA: "[tɕi.be ka.ɡo ɕi.pʰʌ.jo]",
            exampleMeaning: "Tôi muốn về nhà."
        ),
        VocabWord(
            id: "v_like", hangul: "좋아해요", ipa: "[tɕo.a.hɛ.jo]", romanization: "jo-a-hae-yo",
            meaning: "Thích", partOfSpeech: "Động từ", topic: .dailyLife,
            memoryHook: "Chữ ㅎ đứng giữa nguyên âm đọc rất nhẹ như nuốt âm: [tɕo.a.hɛ.jo].",
            exampleKorean: "저는 한국 음식을 좋아해요.", exampleIPA: "[tɕʌ.nɯn han.ɡuk̚ ɯm.ɕi.ɡɯl tɕo.a.hɛ.jo]",
            exampleMeaning: "Tôi thích đồ ăn Hàn Quốc."
        ),
        VocabWord(
            id: "v_tired", hangul: "피곤해요", ipa: "[pʰi.ɡon.hɛ.jo]", romanization: "pi-gon-hae-yo",
            meaning: "Mệt mỏi", partOfSpeech: "Tính từ", topic: .dailyLife,
            memoryHook: "Âm Hán-Hàn: 피곤 (Bì khốn / mệt nhọc) + 해요.",
            exampleKorean: "오늘은 조금 피곤해요.", exampleIPA: "[o.nɯ.ɾɯn tɕo.ɡɯm pʰi.ɡon.hɛ.jo]",
            exampleMeaning: "Hôm nay tôi hơi mệt một chút."
        ),
        VocabWord(
            id: "v_happy", hangul: "행복해요", ipa: "[hɛŋ.bo.kʰɛ.jo]", romanization: "haeng-bo-kae-yo",
            meaning: "Hạnh phúc", partOfSpeech: "Tính từ", topic: .dailyLife,
            memoryHook: "Âm Hán-Hàn: 행복 (Hạnh phúc) + 해요. Lưu ý ㄱ + ㅎ gộp thành âm bật hơi ㅋ [kʰ]!",
            exampleKorean: "지금 정말 행복해요.", exampleIPA: "[tɕi.ɡɯm tɕʌŋ.mal hɛŋ.bo.kʰɛ.jo]",
            exampleMeaning: "Bây giờ tôi thật sự rất hạnh phúc."
        )
    ]

    // MARK: - 3. Khối ghép câu trực quan (S + O + V)

    static let subjectBlocks: [SubjectBlock] = [
        SubjectBlock(id: "s_i", koreanWithParticle: "저는", baseWord: "저", particle: "는", vietnamese: "Tôi"),
        SubjectBlock(id: "s_you", koreanWithParticle: "친구는", baseWord: "친구", particle: "는", vietnamese: "Bạn của tôi"),
        SubjectBlock(id: "s_we", koreanWithParticle: "우리는", baseWord: "우리", particle: "는", vietnamese: "Chúng tôi"),
        SubjectBlock(id: "s_today", koreanWithParticle: "오늘은", baseWord: "오늘", particle: "은", vietnamese: "Hôm nay (tôi)")
    ]

    static let objectBlocks: [ObjectBlock] = [
        ObjectBlock(id: "o_coffee", koreanWithParticle: "커피를", baseWord: "커피", particle: "를", vietnamese: "cà phê", categoryTag: "drink"),
        ObjectBlock(id: "o_water", koreanWithParticle: "물을", baseWord: "물", particle: "을", vietnamese: "nước", categoryTag: "drink"),
        ObjectBlock(id: "o_rice", koreanWithParticle: "밥을", baseWord: "밥", particle: "을", vietnamese: "cơm", categoryTag: "food"),
        ObjectBlock(id: "o_korean", koreanWithParticle: "한국어를", baseWord: "한국어", particle: "를", vietnamese: "tiếng Hàn", categoryTag: "study"),
        ObjectBlock(id: "o_book", koreanWithParticle: "책을", baseWord: "책", particle: "을", vietnamese: "sách", categoryTag: "read"),
        ObjectBlock(id: "o_friend", koreanWithParticle: "친구를", baseWord: "친구", particle: "를", vietnamese: "bạn bè", categoryTag: "meet"),
        ObjectBlock(id: "o_home", koreanWithParticle: "집에", baseWord: "집", particle: "에", vietnamese: "về nhà", categoryTag: "place"),
        ObjectBlock(id: "o_company", koreanWithParticle: "회사에", baseWord: "회사", particle: "에", vietnamese: "đến công ty", categoryTag: "place"),
        ObjectBlock(id: "o_cafe", koreanWithParticle: "카페에", baseWord: "카페", particle: "에", vietnamese: "đến quán cà phê", categoryTag: "place")
    ]

    static let verbBlocks: [VerbBlock] = [
        VerbBlock(
            id: "vb_drink", dictionaryForm: "마시다",
            politePresent: "마셔요", politePast: "마셨어요", politeWant: "마시고 싶어요", politeRequest: "마시세요",
            vietnameseRoot: "uống", compatibleTags: ["drink"]
        ),
        VerbBlock(
            id: "vb_eat", dictionaryForm: "먹다",
            politePresent: "먹어요", politePast: "먹었어요", politeWant: "먹고 싶어요", politeRequest: "드세요",
            vietnameseRoot: "ăn", compatibleTags: ["food"]
        ),
        VerbBlock(
            id: "vb_study", dictionaryForm: "공부하다",
            politePresent: "공부해요", politePast: "공부했어요", politeWant: "공부하고 싶어요", politeRequest: "공부하세요",
            vietnameseRoot: "học", compatibleTags: ["study"]
        ),
        VerbBlock(
            id: "vb_read", dictionaryForm: "읽다",
            politePresent: "읽어요", politePast: "읽었어요", politeWant: "읽고 싶어요", politeRequest: "읽으세요",
            vietnameseRoot: "đọc", compatibleTags: ["read"]
        ),
        VerbBlock(
            id: "vb_meet", dictionaryForm: "만나다",
            politePresent: "만나요", politePast: "만났어요", politeWant: "만나고 싶어요", politeRequest: "만나세요",
            vietnameseRoot: "gặp", compatibleTags: ["meet"]
        ),
        VerbBlock(
            id: "vb_go", dictionaryForm: "가다",
            politePresent: "가요", politePast: "갔어요", politeWant: "가고 싶어요", politeRequest: "가세요",
            vietnameseRoot: "đi", compatibleTags: ["place"]
        ),
        VerbBlock(
            id: "vb_like", dictionaryForm: "좋아하다",
            politePresent: "좋아해요", politePast: "좋아했어요", politeWant: "좋아하고 싶어요", politeRequest: "좋아하세요",
            vietnameseRoot: "thích", compatibleTags: ["drink", "food", "study", "read", "meet"]
        ),
        VerbBlock(
            id: "vb_buy", dictionaryForm: "사다",
            politePresent: "사요", politePast: "샀어요", politeWant: "사고 싶어요", politeRequest: "사세요",
            vietnameseRoot: "mua", compatibleTags: ["drink", "food", "read"]
        )
    ]

    // MARK: - 4. Mẫu câu giao tiếp hàng ngày & Luyện thuộc câu

    static let dailySentences: [DailySentence] = [
        // Quán cà phê
        DailySentence(
            id: "ds_cafe_1", topic: .cafe,
            korean: "아이스 아메리카노 한 잔 주세요.",
            ipa: "[a.i.sɯ a.me.ɾi.kʰa.no han tɕan tɕu.se.jo]",
            romanization: "a-i-seu a-me-ri-ka-no han jan ju-se-yo",
            vietnamese: "Cho tôi một ly Americano đá ạ.",
            chunks: ["아이스", "아메리카노", "한 잔", "주세요."],
            clozeMissingWord: "주세요",
            clozePrompt: "아이스 아메리카노 한 잔 ______.",
            usageTip: "Cấu trúc '[Đồ uống] + [Số lượng] 잔 주세요' dùng gọi món ở mọi quán cà phê Hàn Quốc."
        ),
        DailySentence(
            id: "ds_cafe_2", topic: .cafe,
            korean: "여기서 마시고 갈게요.",
            ipa: "[jʌ.ɡi.sʌ ma.ɕi.ɡo kal.k͈e.jo]",
            romanization: "yeo-gi-seo ma-si-go gal-ge-yo",
            vietnamese: "Tôi sẽ uống tại quán ạ.",
            chunks: ["여기서", "마시고", "갈게요."],
            clozeMissingWord: "여기서",
            clozePrompt: "______ 마시고 갈게요.",
            usageTip: "Khi nhân viên hỏi '드시고 가세요?' (Uống tại đây không?), trả lời câu này."
        ),
        DailySentence(
            id: "ds_cafe_3", topic: .cafe,
            korean: "와이파이 비밀번호가 뭐예요?",
            ipa: "[wa.i.pʰa.i pi.mil.bʌn.ho.ɡa mwʌ.je.jo]",
            romanization: "wa-i-pa-i bi-mil-beon-ho-ga mwo-ye-yo",
            vietnamese: "Mật khẩu Wi-Fi là gì vậy ạ?",
            chunks: ["와이파이", "비밀번호가", "뭐예요?"],
            clozeMissingWord: "비밀번호가",
            clozePrompt: "와이파이 ______ 뭐예요?",
            usageTip: "비밀번호 = mật khẩu. Rất hữu ích khi ngồi quán cà phê."
        ),

        // Nhà hàng
        DailySentence(
            id: "ds_rest_1", topic: .restaurant,
            korean: "여기요, 주문할게요!",
            ipa: "[jʌ.ɡi.jo, tɕu.mun.hal.k͈e.jo]",
            romanization: "yeo-gi-yo, ju-mun-hal-ge-yo",
            vietnamese: "Cho ơi / Anh chị ơi, cho tôi gọi món!",
            chunks: ["여기요,", "주문할게요!"],
            clozeMissingWord: "주문할게요",
            clozePrompt: "여기요, ______!",
            usageTip: "'여기요!' (Ở đây ạ!) là cách gọi nhân viên phục vụ tự nhiên nhất ở Hàn."
        ),
        DailySentence(
            id: "ds_rest_2", topic: .restaurant,
            korean: "안 맵게 해 주세요.",
            ipa: "[an mɛp̚.k͈e hɛ tɕu.se.jo]",
            romanization: "an maep-ge hae ju-se-yo",
            vietnamese: "Làm ơn làm không cay giúp tôi ạ.",
            chunks: ["안", "맵게", "해", "주세요."],
            clozeMissingWord: "맵게",
            clozePrompt: "안 ______ 해 주세요.",
            usageTip: "안 + tính từ/động từ = không... Nếu muốn cay ít, nói '덜 맵게 해 주세요'."
        ),
        DailySentence(
            id: "ds_rest_3", topic: .restaurant,
            korean: "계산서 좀 주세요.",
            ipa: "[ke.san.sʌ tɕom tɕu.se.jo]",
            romanization: "gye-san-seo jom ju-se-yo",
            vietnamese: "Cho tôi xin hóa đơn thanh toán ạ.",
            chunks: ["계산서", "좀", "주세요."],
            clozeMissingWord: "계산서",
            clozePrompt: "______ 좀 주세요.",
            usageTip: "Thêm '좀' (một chút) giúp câu yêu cầu mềm mại và lịch sự hơn."
        ),

        // Mua sắm
        DailySentence(
            id: "ds_shop_1", topic: .shopping,
            korean: "이거 얼마예요?",
            ipa: "[i.ɡʌ ʌl.ma.je.jo]",
            romanization: "i-geo eol-ma-ye-yo",
            vietnamese: "Cái này bao nhiêu tiền ạ?",
            chunks: ["이거", "얼마예요?"],
            clozeMissingWord: "얼마예요",
            clozePrompt: "이거 ______?",
            usageTip: "Chỉ tay vào món đồ và hỏi '이거 얼마예요?'."
        ),
        DailySentence(
            id: "ds_shop_2", topic: .shopping,
            korean: "다른 색깔 있어요?",
            ipa: "[ta.ɾɯn sɛk̚.k͈al i.s͈ʌ.jo]",
            romanization: "da-reun saek-kkal i-sseo-yo",
            vietnamese: "Có màu khác không ạ?",
            chunks: ["다른", "색깔", "있어요?"],
            clozeMissingWord: "색깔",
            clozePrompt: "다른 ______ 있어요?",
            usageTip: "Thay '색깔' (màu sắc) bằng '사이즈' (size/cỡ) để hỏi cỡ khác!"
        ),
        DailySentence(
            id: "ds_shop_3", topic: .shopping,
            korean: "카드 결제 돼요?",
            ipa: "[kʰa.dɯ kjʌl.tɕ͈e twɛ.jo]",
            romanization: "ka-deu gyeol-je dwae-yo",
            vietnamese: "Thanh toán bằng thẻ được không ạ?",
            chunks: ["카드", "결제", "돼요?"],
            clozeMissingWord: "결제",
            clozePrompt: "카드 ______ 돼요?",
            usageTip: "결제 = thanh toán. Có thể nói gọn '카드 돼요?'."
        ),

        // Hỏi đường
        DailySentence(
            id: "ds_dir_1", topic: .directions,
            korean: "실례지만, 지하철역이 어디예요?",
            ipa: "[ɕil.lje.dʑi.man, tɕi.ha.tɕʰʌ.ɾjʌ.ɡi ʌ.di.je.jo]",
            romanization: "sil-lye-ji-man, ji-ha-cheol-yeo-gi eo-di-ye-yo",
            vietnamese: "Xin lỗi cho hỏi, ga tàu điện ngầm ở đâu ạ?",
            chunks: ["실례지만,", "지하철역이", "어디예요?"],
            clozeMissingWord: "실례지만",
            clozePrompt: "______, 지하철역이 어디예요?",
            usageTip: "Mở đầu bằng '실례지만' (Xin lỗi làm phiền chút nhưng...) cực kỳ lịch sự."
        ),
        DailySentence(
            id: "ds_dir_2", topic: .directions,
            korean: "여기서 멀어요?",
            ipa: "[jʌ.ɡi.sʌ mʌ.ɾʌ.jo]",
            romanization: "yeo-gi-seo meo-reo-yo",
            vietnamese: "Từ đây đến đó có xa không ạ?",
            chunks: ["여기서", "멀어요?"],
            clozeMissingWord: "멀어요",
            clozePrompt: "여기서 ______?",
            usageTip: "Nếu muốn hỏi 'có gần không?', thay bằng '가까워요?'."
        ),
        DailySentence(
            id: "ds_dir_3", topic: .directions,
            korean: "이 버스가 명동에 가요?",
            ipa: "[i pʌ.s͈ɯ.ɡa mjʌŋ.doŋ.e ka.jo]",
            romanization: "i beo-seu-ga myeong-dong-e ga-yo",
            vietnamese: "Xe buýt này có đi Myeongdong không ạ?",
            chunks: ["이", "버스가", "명동에", "가요?"],
            clozeMissingWord: "명동에",
            clozePrompt: "이 버스가 ______ 가요?",
            usageTip: "Thay '명동' bằng tên địa điểm bạn muốn đến."
        ),

        // Làm quen
        DailySentence(
            id: "ds_intro_1", topic: .introduce,
            korean: "저는 베트남에서 왔어요.",
            ipa: "[tɕʌ.nɯn pe.tʰɯ.na.me.sʌ wa.s͈ʌ.jo]",
            romanization: "jeo-neun be-teu-nam-e-seo wa-sseo-yo",
            vietnamese: "Tôi đến từ Việt Nam.",
            chunks: ["저는", "베트남에서", "왔어요."],
            clozeMissingWord: "베트남에서",
            clozePrompt: "저는 ______ 왔어요.",
            usageTip: "베트남 = Việt Nam. Đuôi '에서 왔어요' = đến từ..."
        ),
        DailySentence(
            id: "ds_intro_2", topic: .introduce,
            korean: "한국어를 조금 할 줄 알아요.",
            ipa: "[han.ɡu.ɡʌ.ɾɯl tɕo.ɡɯm hal tɕ͈ul a.ɾa.jo]",
            romanization: "han-gu-geo-reul jo-geum hal jul a-ra-yo",
            vietnamese: "Tôi biết nói tiếng Hàn một chút ạ.",
            chunks: ["한국어를", "조금", "할 줄", "알아요."],
            clozeMissingWord: "조금",
            clozePrompt: "한국어를 ______ 할 줄 알아요.",
            usageTip: "조금 = một chút. Rất tự nhiên khi khiêm tốn nói về trình độ tiếng Hàn."
        ),
        DailySentence(
            id: "ds_intro_3", topic: .introduce,
            korean: "이름이 뭐예요?",
            ipa: "[i.ɾɯ.mi mwʌ.je.jo]",
            romanization: "i-reu-mi mwo-ye-yo",
            vietnamese: "Bạn tên là gì?",
            chunks: ["이름이", "뭐예요?"],
            clozeMissingWord: "이름이",
            clozePrompt: "______ 뭐예요?",
            usageTip: "Liên âm tự nhiên: 이름 + 이 -> [i.ɾɯ.mi]."
        ),

        // Cần giúp đỡ
        DailySentence(
            id: "ds_help_1", topic: .emergency,
            korean: "천천히 말씀해 주세요.",
            ipa: "[tɕʰʌn.tɕʰʌn.hi mal.s͈ɯm.hɛ tɕu.se.jo]",
            romanization: "cheon-cheon-hi mal-sseum-hae ju-se-yo",
            vietnamese: "Xin hãy nói chậm lại giúp tôi ạ.",
            chunks: ["천천히", "말씀해", "주세요."],
            clozeMissingWord: "천천히",
            clozePrompt: "______ 말씀해 주세요.",
            usageTip: "Câu cứu cánh khi người Hàn nói quá nhanh!"
        ),
        DailySentence(
            id: "ds_help_2", topic: .emergency,
            korean: "다시 한 번 말해 주세요.",
            ipa: "[ta.ɕi han bʌn mal.hɛ tɕu.se.jo]",
            romanization: "da-si han beon mal-hae ju-se-yo",
            vietnamese: "Làm ơn nói lại một lần nữa ạ.",
            chunks: ["다시", "한 번", "말해", "주세요."],
            clozeMissingWord: "다시",
            clozePrompt: "______ 한 번 말해 주세요.",
            usageTip: "다시 = lại, 한 번 = một lần."
        ),
        DailySentence(
            id: "ds_help_3", topic: .emergency,
            korean: "저 좀 도와주세요!",
            ipa: "[tɕʌ tɕom to.wa.dʑu.se.jo]",
            romanization: "jeo jom do-wa-ju-se-yo",
            vietnamese: "Làm ơn giúp tôi với!",
            chunks: ["저", "좀", "도와주세요!"],
            clozeMissingWord: "도와주세요",
            clozePrompt: "저 좀 ______!",
            usageTip: "Dùng khi cần sự giúp đỡ khẩn cấp hoặc hỏi nhờ ai đó."
        )
    ]
}
