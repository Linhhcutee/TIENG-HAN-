window.KoreanData = {
  ipaCategories: [
    "Phụ âm cơ bản",
    "Phụ âm căng",
    "Nguyên âm cơ bản",
    "Nguyên âm ghép"
  ],

  ipaCharacters: [
    { id:"c_g", hangul:"ㄱ", name:"Giyeok (기역)", ipa:"[k ~ ɡ]", rom:"g / k", category:"Phụ âm cơ bản", tip:"Đầu từ đọc nhẹ giữa 'c/k' và 'g' (không bật hơi). Giữa 2 nguyên âm đọc như 'g' nhẹ.", mouth:"Cuống lưỡi chạm vòm mềm rồi thả nhẹ, không đẩy luồng hơi mạnh.", exWord:"가방", exIPA:"[ka.baŋ]", exMeaning:"Cái cặp / túi xách" },
    { id:"c_n", hangul:"ㄴ", name:"Nieun (니은)", ipa:"[n]", rom:"n", category:"Phụ âm cơ bản", tip:"Giống hệt âm 'n' trong tiếng Việt.", mouth:"Đầu lưỡi chạm nhẹ lợi trên, hơi thoát qua mũi.", exWord:"나라", exIPA:"[na.ɾa]", exMeaning:"Đất nước" },
    { id:"c_d", hangul:"ㄷ", name:"Digeut (디귿)", ipa:"[t ~ d]", rom:"d / t", category:"Phụ âm cơ bản", tip:"Đầu từ đọc nhẹ giữa 't' và 'đ' (không bật hơi). Giữa từ đọc như 'đ' nhẹ.", mouth:"Đầu lưỡi chạm chân răng trên, không bật hơi.", exWord:"다리", exIPA:"[ta.ɾi]", exMeaning:"Cái chân / cây cầu" },
    { id:"c_r", hangul:"ㄹ", name:"Rieul (리을)", ipa:"[ɾ ~ l]", rom:"r / l", category:"Phụ âm cơ bản", tip:"Đầu/giữa từ đọc lướt nhẹ 1 nhịp như 'r'. Cuối từ (batchim) đọc như 'l' uốn lưỡi.", mouth:"Đầu lưỡi chạm nhanh 1 lần vào lợi trên rồi thả ra.", exWord:"라면", exIPA:"[ɾa.mjʌn]", exMeaning:"Mì gói" },
    { id:"c_m", hangul:"ㅁ", name:"Mieum (미음)", ipa:"[m]", rom:"m", category:"Phụ âm cơ bản", tip:"Giống hệt âm 'm' trong tiếng Việt.", mouth:"Hai môi khép nhẹ, âm thoát qua mũi.", exWord:"마음", exIPA:"[ma.ɯm]", exMeaning:"Tấm lòng" },
    { id:"c_b", hangul:"ㅂ", name:"Bieup (비읍)", ipa:"[p ~ b]", rom:"b / p", category:"Phụ âm cơ bản", tip:"Đầu từ đọc nhẹ giữa 'p' và 'b'. Giữa nguyên âm đọc như 'b'.", mouth:"Hai môi mím lại rồi mở nhẹ.", exWord:"바다", exIPA:"[pa.da]", exMeaning:"Biển" },
    { id:"c_s", hangul:"ㅅ", name:"Siot (시옷)", ipa:"[s ~ ɕ]", rom:"s / sh", category:"Phụ âm cơ bản", tip:"Đọc như 'x/s' nhẹ. Trước 'ㅣ/ㅑ/ㅕ/ㅛ/ㅠ' đọc mềm thành 'sh' [ɕ].", mouth:"Đầu lưỡi gần răng trên, đẩy hơi xì nhẹ.", exWord:"사랑", exIPA:"[sa.ɾaŋ]", exMeaning:"Tình yêu" },
    { id:"c_ng", hangul:"ㅇ", name:"Ieung (이응)", ipa:"[∅ / ŋ]", rom:"- / ng", category:"Phụ âm cơ bản", tip:"Đứng đầu âm tiết thì CÂM. Đứng cuối (batchim) đọc là 'ng' [ŋ].", mouth:"Đầu từ: mở thẳng nguyên âm. Cuối từ: cuống lưỡi nâng lên tạo âm 'ng'.", exWord:"안녕", exIPA:"[an.njʌŋ]", exMeaning:"Xin chào" },
    { id:"c_j", hangul:"ㅈ", name:"Jieut (지읒)", ipa:"[tɕ ~ dʑ]", rom:"j", category:"Phụ âm cơ bản", tip:"Gần giống âm 'ch' nhẹ tiếng Việt (không bật hơi). Giữa từ đọc hơi giống 'd/j'.", mouth:"Mặt lưỡi chạm vòm cứng, thả nhẹ.", exWord:"자다", exIPA:"[tɕa.da]", exMeaning:"Ngủ" },
    { id:"c_ch", hangul:"ㅊ", name:"Chieut (치읓)", ipa:"[tɕʰ]", rom:"ch", category:"Phụ âm cơ bản", tip:"Giống 'ㅈ' nhưng BẬT HƠI MẠNH. Đặt tay trước miệng phải thấy luồng gió.", mouth:"Mặt lưỡi chạm vòm cứng rồi bật hơi mạnh.", exWord:"친구", exIPA:"[tɕʰin.ɡu]", exMeaning:"Bạn bè" },
    { id:"c_k", hangul:"ㅋ", name:"Kieuk (키읔)", ipa:"[kʰ]", rom:"k", category:"Phụ âm cơ bản", tip:"Giống 'ㄱ' nhưng BẬT HƠI MẠNH (như 'kh' trong 'key').", mouth:"Cuống lưỡi chặn hơi rồi bật mạnh.", exWord:"커피", exIPA:"[kʰʌ.pʰi]", exMeaning:"Cà phê" },
    { id:"c_t", hangul:"ㅌ", name:"Tieut (티읕)", ipa:"[tʰ]", rom:"t", category:"Phụ âm cơ bản", tip:"Giống âm 'th' tiếng Việt nhưng bật hơi sắc và gọn hơn.", mouth:"Đầu lưỡi chạm chân răng trên và bật hơi mạnh.", exWord:"토요일", exIPA:"[tʰo.jo.il]", exMeaning:"Thứ Bảy" },
    { id:"c_p", hangul:"ㅍ", name:"Pieup (피읖)", ipa:"[pʰ]", rom:"p", category:"Phụ âm cơ bản", tip:"Giống 'p' bật hơi mạnh (như 'pen').", mouth:"Hai môi mím chặt rồi bật mạnh luồng hơi.", exWord:"포도", exIPA:"[pʰo.do]", exMeaning:"Quả nho" },
    { id:"c_h", hangul:"ㅎ", name:"Hieut (히읗)", ipa:"[h]", rom:"h", category:"Phụ âm cơ bản", tip:"Giống âm 'h' tiếng Việt. Giữa từ thường đọc rất nhẹ.", mouth:"Mở thanh quản, đẩy nhẹ hơi ấm.", exWord:"하늘", exIPA:"[ha.nɯl]", exMeaning:"Bầu trời" },

    { id:"dc_kk", hangul:"ㄲ", name:"Ssang-giyeok (쌍기역)", ipa:"[k͈]", rom:"kk", category:"Phụ âm căng", tip:"Căng cơ họng, đọc dứt khoát như 'c' nặng, KHÔNG bật hơi.", mouth:"Nén hơi ở cuống lưỡi, thả gọn và căng.", exWord:"꽃", exIPA:"[k͈ot̚]", exMeaning:"Bông hoa" },
    { id:"dc_tt", hangul:"ㄸ", name:"Ssang-digeut (쌍디귿)", ipa:"[t͈]", rom:"tt", category:"Phụ âm căng", tip:"Đọc căng và chắc gần giống 't' không bật hơi.", mouth:"Đầu lưỡi ấn chắc vào chân răng trên.", exWord:"딸기", exIPA:"[t͈al.ɡi]", exMeaning:"Dâu tây" },
    { id:"dc_pp", hangul:"ㅃ", name:"Ssang-bieup (쌍비읍)", ipa:"[p͈]", rom:"pp", category:"Phụ âm căng", tip:"Mím chặt hai môi rồi mở dứt khoát, KHÔNG bật hơi.", mouth:"Hai môi ép chặt, căng cơ môi.", exWord:"빵", exIPA:"[p͈aŋ]", exMeaning:"Bánh mì" },
    { id:"dc_ss", hangul:"ㅆ", name:"Ssang-siot (쌍시옷)", ipa:"[s͈]", rom:"ss", category:"Phụ âm căng", tip:"Đọc âm 'x/s' sắc, mạnh và căng hơn 'ㅅ' rõ rệt.", mouth:"Lưỡi ép gần vòm lợi, đẩy hơi sắc.", exWord:"쓰다", exIPA:"[s͈ɯ.da]", exMeaning:"Viết / đắng" },
    { id:"dc_jj", hangul:"ㅉ", name:"Ssang-jieut (쌍지읒)", ipa:"[tɕ͈]", rom:"jj", category:"Phụ âm căng", tip:"Đọc căng, dứt khoát như 'ch' nặng không bật hơi.", mouth:"Mặt lưỡi ép chặt vòm cứng rồi bật căng.", exWord:"짜다", exIPA:"[tɕ͈a.da]", exMeaning:"Mặn" },

    { id:"v_a", hangul:"ㅏ", name:"A (아)", ipa:"[a]", rom:"a", category:"Nguyên âm cơ bản", tip:"Giống hệt âm 'a' tiếng Việt.", mouth:"Mở miệng rộng tự nhiên, lưỡi hạ thấp.", exWord:"아이", exIPA:"[a.i]", exMeaning:"Em bé" },
    { id:"v_ya", hangul:"ㅑ", name:"Ya (야)", ipa:"[ja]", rom:"ya", category:"Nguyên âm cơ bản", tip:"Đọc nhanh 'i + a' thành 'ya'.", mouth:"Lưỡi bắt đầu ở 'i' rồi mở sang 'a'.", exWord:"야구", exIPA:"[ja.ɡu]", exMeaning:"Bóng chày" },
    { id:"v_eo", hangul:"ㅓ", name:"Eo (어)", ipa:"[ʌ]", rom:"eo", category:"Nguyên âm cơ bản", tip:"Mở miệng rộng như 'o' nhưng phát âm 'ơ' (không tròn môi).", mouth:"Môi thả lỏng, hàm hạ nhẹ.", exWord:"어머니", exIPA:"[ʌ.mʌ.ni]", exMeaning:"Mẹ" },
    { id:"v_yeo", hangul:"ㅕ", name:"Yeo (여)", ipa:"[jʌ]", rom:"yeo", category:"Nguyên âm cơ bản", tip:"Ghép nhanh 'i + ㅓ' (giữa 'dơ' và 'do').", mouth:"Lướt từ 'i' sang khẩu hình 'ㅓ'.", exWord:"여름", exIPA:"[jʌ.ɾɯm]", exMeaning:"Mùa hè" },
    { id:"v_o", hangul:"ㅗ", name:"O (오)", ipa:"[o]", rom:"o", category:"Nguyên âm cơ bản", tip:"Giống âm 'ô' tiếng Việt, tròn môi hơn chút.", mouth:"Môi chu tròn nhỏ.", exWord:"오늘", exIPA:"[o.nɯl]", exMeaning:"Hôm nay" },
    { id:"v_yo", hangul:"ㅛ", name:"Yo (요)", ipa:"[jo]", rom:"yo", category:"Nguyên âm cơ bản", tip:"Ghép nhanh 'i + ô' (như 'yô').", mouth:"Lướt từ 'i' sang chu môi 'ㅗ'.", exWord:"요리", exIPA:"[jo.ɾi]", exMeaning:"Nấu ăn" },
    { id:"v_u", hangul:"ㅜ", name:"U (우)", ipa:"[u]", rom:"u", category:"Nguyên âm cơ bản", tip:"Giống âm 'u' tiếng Việt, chu môi gọn.", mouth:"Môi chu tròn nhỏ ra trước.", exWord:"우유", exIPA:"[u.ju]", exMeaning:"Sữa tươi" },
    { id:"v_yu", hangul:"ㅠ", name:"Yu (유)", ipa:"[ju]", rom:"yu", category:"Nguyên âm cơ bản", tip:"Ghép nhanh 'i + u' (như 'iu').", mouth:"Lướt từ 'i' sang 'ㅜ'.", exWord:"유리", exIPA:"[ju.ɾi]", exMeaning:"Thủy tinh" },
    { id:"v_eu", hangul:"ㅡ", name:"Eu (으)", ipa:"[ɯ]", rom:"eu", category:"Nguyên âm cơ bản", tip:"Giống âm 'ư' tiếng Việt, kéo nhẹ khóe miệng sang hai bên.", mouth:"Khóe miệng dẹt ngang, không chu môi.", exWord:"음악", exIPA:"[ɯ.mak̚]", exMeaning:"Âm nhạc" },
    { id:"v_i", hangul:"ㅣ", name:"I (이)", ipa:"[i]", rom:"i", category:"Nguyên âm cơ bản", tip:"Giống hệt âm 'i' tiếng Việt.", mouth:"Khóe miệng mở ngang nhẹ.", exWord:"이름", exIPA:"[i.ɾɯm]", exMeaning:"Tên" },

    { id:"cv_ae", hangul:"ㅐ", name:"Ae (애)", ipa:"[ɛ]", rom:"ae", category:"Nguyên âm ghép", tip:"Đọc gần giống 'e' mở rộng miệng.", mouth:"Mở miệng rộng hơn 'ㅔ'.", exWord:"개", exIPA:"[kɛ]", exMeaning:"Con chó" },
    { id:"cv_e", hangul:"ㅔ", name:"E (ê)", ipa:"[e]", rom:"e", category:"Nguyên âm ghép", tip:"Giống âm 'ê' tiếng Việt.", mouth:"Miệng mở vừa.", exWord:"세계", exIPA:"[se.ɡje]", exMeaning:"Thế giới" },
    { id:"cv_wa", hangul:"ㅘ", name:"Wa (와)", ipa:"[wa]", rom:"wa", category:"Nguyên âm ghép", tip:"Ghép nhanh 'ô + a' thành 'oa'.", mouth:"Chu môi 'ㅗ' rồi mở sang 'ㅏ'.", exWord:"과일", exIPA:"[kwa.il]", exMeaning:"Hoa quả" },
    { id:"cv_wo", hangul:"ㅝ", name:"Wo (워)", ipa:"[wʌ]", rom:"wo", category:"Nguyên âm ghép", tip:"Ghép nhanh 'u + ơ' thành 'uơ'.", mouth:"Chu môi 'ㅜ' rồi thả lỏng sang 'ㅓ'.", exWord:"원", exIPA:"[wʌn]", exMeaning:"Đồng Won" },
    { id:"cv_wi", hangul:"ㅟ", name:"Wi (위)", ipa:"[wi]", rom:"wi", category:"Nguyên âm ghép", tip:"Ghép nhanh 'u + i' thành 'uy'.", mouth:"Chu môi 'ㅜ' rồi kéo ngang sang 'ㅣ'.", exWord:"위", exIPA:"[wi]", exMeaning:"Phía trên" },
    { id:"cv_ui", hangul:"ㅢ", name:"Ui (의)", ipa:"[ɰi]", rom:"ui", category:"Nguyên âm ghép", tip:"Ghép nhanh 'ư + i' thành 'ưi'. Khi mang nghĩa 'của' đọc là 'ê'.", mouth:"Từ khẩu hình 'ㅡ' trượt sang 'ㅣ'.", exWord:"의사", exIPA:"[ɰi.sa]", exMeaning:"Bác sĩ" }
  ],

  vocabTopics: ["Chào hỏi", "Ăn uống", "Mua sắm", "Di chuyển", "Học & Làm", "Sinh hoạt"],

  vocabulary: [
    { id:"v_hello", hangul:"안녕하세요", ipa:"[an.njʌŋ.ha.se.jo]", rom:"an-nyeong-ha-se-yo", meaning:"Xin chào (lịch sự)", pos:"Cụm chào hỏi", topic:"Chào hỏi", hook:"안녕 (bình an) + 하세요 (xin hãy) = Chúc bình an -> Xin chào!", exKo:"안녕하세요, 저는 민수예요.", exIPA:"[an.njʌŋ.ha.se.jo, tɕʌ.nɯn min.su.je.jo]", exVi:"Xin chào, tôi là Minsu." },
    { id:"v_thanks", hangul:"감사합니다", ipa:"[kam.sa.ham.ni.da]", rom:"gam-sa-ham-ni-da", meaning:"Cảm ơn nhiều", pos:"Cụm cảm ơn", topic:"Chào hỏi", hook:"Âm Hán-Hàn: 감사 (Cảm tạ) + 합니다. Lưu ý 'ㅂ+ㄴ' biến âm thành [mn]!", exKo:"도와주셔서 감사합니다.", exIPA:"[to.wa.dʑu.ɕʌ.sʌ kam.sa.ham.ni.da]", exVi:"Cảm ơn vì đã giúp đỡ tôi." },
    { id:"v_sorry", hangul:"죄송합니다", ipa:"[tɕwe.soŋ.ham.ni.da]", rom:"joe-song-ham-ni-da", meaning:"Tôi xin lỗi", pos:"Cụm xin lỗi", topic:"Chào hỏi", hook:"죄송 (Tội tụng/lỗi) + 합니다. Dùng lịch sự với người lạ.", exKo:"늦어서 죄송합니다.", exIPA:"[nɯ.dʑʌ.sʌ tɕwe.soŋ.ham.ni.da]", exVi:"Xin lỗi vì tôi đến muộn." },
    { id:"v_yes", hangul:"네", ipa:"[ne]", rom:"ne", meaning:"Vâng / Dạ / Đúng rồi", pos:"Thán từ", topic:"Chào hỏi", hook:"Ngắn gọn, đọc giống 'nê' nhẹ.", exKo:"네, 알겠습니다.", exIPA:"[ne, al.ɡet̚.s͈ɯm.ni.da]", exVi:"Vâng, tôi hiểu rồi ạ." },
    { id:"v_no", hangul:"아니요", ipa:"[a.ni.jo]", rom:"a-ni-yo", meaning:"Không / Không phải", pos:"Thán từ", topic:"Chào hỏi", hook:"Nhớ cụm 'À ni dô' -> Không đâu!", exKo:"아니요, 괜찮아요.", exIPA:"[a.ni.jo, kwɛn.tɕʰa.na.jo]", exVi:"Không, không sao đâu." },

    { id:"v_coffee", hangul:"커피", ipa:"[kʰʌ.pʰi]", rom:"keo-pi", meaning:"Cà phê", pos:"Danh từ", topic:"Ăn uống", hook:"Phiên âm từ 'Coffee' với 2 âm bật hơi ㅋ [kʰ] và ㅍ [pʰ].", exKo:"아이스 커피 한 잔 주세요.", exIPA:"[a.i.sɯ kʰʌ.pʰi han tɕan tɕu.se.jo]", exVi:"Cho tôi 1 ly cà phê đá." },
    { id:"v_water", hangul:"물", ipa:"[mul]", rom:"mul", meaning:"Nước", pos:"Danh từ", topic:"Ăn uống", hook:"Đọc như 'mul' (uốn lưỡi chữ L ở cuối).", exKo:"물 좀 주세요.", exIPA:"[mul tɕom tɕu.se.jo]", exVi:"Cho tôi xin chút nước." },
    { id:"v_rice", hangul:"밥", ipa:"[pap̚]", rom:"bap", meaning:"Cơm / Bữa ăn", pos:"Danh từ", topic:"Ăn uống", hook:"Âm cuối ㅂ [p̚] khép môi lại, không bật hơi.", exKo:"밥을 먹었어요?", exIPA:"[pa.bɯl mʌ.ɡʌ.s͈ʌ.jo]", exVi:"Bạn đã ăn cơm chưa?" },
    { id:"v_delicious", hangul:"맛있어요", ipa:"[ma.ɕi.s͈ʌ.jo]", rom:"ma-si-sseo-yo", meaning:"Ngon quá", pos:"Tính từ", topic:"Ăn uống", hook:"맛 (vị) + 있어요 (có) = Có vị -> Ngon!", exKo:"이 음식이 정말 맛있어요!", exIPA:"[i ɯm.ɕi.ɡi tɕʌŋ.mal ma.ɕi.s͈ʌ.jo]", exVi:"Món ăn này thật sự rất ngon!" },
    { id:"v_spicy", hangul:"매워요", ipa:"[mɛ.wʌ.jo]", rom:"mae-wo-yo", meaning:"Cay", pos:"Tính từ", topic:"Ăn uống", hook:"Gốc từ 맵다 (cay) -> chia đuôi thành 매워요.", exKo:"너무 매워요, 물 주세요.", exIPA:"[nʌ.mu mɛ.wʌ.jo, mul tɕu.se.jo]", exVi:"Cay quá, cho tôi xin nước." },

    { id:"v_howmuch", hangul:"얼마예요", ipa:"[ʌl.ma.je.jo]", rom:"eol-ma-ye-yo", meaning:"Bao nhiêu tiền ạ?", pos:"Câu hỏi", topic:"Mua sắm", hook:"얼마 (bao nhiêu) + 예요 (là). Câu cửa miệng khi đi mua đồ!", exKo:"이거 얼마예요?", exIPA:"[i.ɡʌ ʌl.ma.je.jo]", exVi:"Cái này bao nhiêu tiền ạ?" },
    { id:"v_expensive", hangul:"비싸요", ipa:"[pi.s͈a.jo]", rom:"bi-ssa-yo", meaning:"Đắt quá", pos:"Tính từ", topic:"Mua sắm", hook:"Chữ ㅆ [s͈] đọc căng mạnh -> nhấn mạnh cảm giác 'đắt'!", exKo:"조금 비싸요. 깎아 주세요.", exIPA:"[tɕo.ɡɯm pi.s͈a.jo. k͈a.k͈a tɕu.se.jo]", exVi:"Hơi đắt ạ. Giảm giá giúp tôi." },
    { id:"v_cheap", hangul:"싸요", ipa:"[s͈a.jo]", rom:"ssa-yo", meaning:"Rẻ", pos:"Tính từ", topic:"Mua sắm", hook:"비싸요 (đắt) bỏ '비' đi thành 싸요 (rẻ)!", exKo:"여기는 정말 싸요.", exIPA:"[jʌ.ɡi.nɯn tɕʌŋ.mal s͈a.jo]", exVi:"Ở đây thật sự rất rẻ." },
    { id:"v_card", hangul:"카드", ipa:"[kʰa.dɯ]", rom:"ka-deu", meaning:"Thẻ (ngân hàng)", pos:"Danh từ", topic:"Mua sắm", hook:"Phiên âm từ 'Card' -> 카 + 드.", exKo:"카드로 계산할게요.", exIPA:"[kʰa.dɯ.ɾo ke.san.hal.k͈e.jo]", exVi:"Tôi sẽ thanh toán bằng thẻ." },

    { id:"v_subway", hangul:"지하철", ipa:"[tɕi.ha.tɕʰʌl]", rom:"ji-ha-cheol", meaning:"Tàu điện ngầm", pos:"Danh từ", topic:"Di chuyển", hook:"Âm Hán-Hàn: 지하 (Địa hạ) + 철 (Thiết/đường sắt).", exKo:"지하철역이 어디예요?", exIPA:"[tɕi.ha.tɕʰʌ.ɾjʌ.ɡi ʌ.di.je.jo]", exVi:"Ga tàu điện ngầm ở đâu ạ?" },
    { id:"v_where", hangul:"어디", ipa:"[ʌ.di]", rom:"eo-di", meaning:"Ở đâu", pos:"Nghi vấn", topic:"Di chuyển", hook:"Nhớ ngắn gọn: 'Ơ đi đâu?' -> 어디 (Ở đâu).", exKo:"화장실이 어디예요?", exIPA:"[hwa.dʑaŋ.ɕi.ɾi ʌ.di.je.jo]", exVi:"Nhà vệ sinh ở đâu ạ?" },
    { id:"v_airport", hangul:"공항", ipa:"[koŋ.haŋ]", rom:"gong-hang", meaning:"Sân bay", pos:"Danh từ", topic:"Di chuyển", hook:"Âm Hán-Hàn: 공 (Không) + 항 (Hàng/cảng).", exKo:"공항에 가고 싶어요.", exIPA:"[koŋ.haŋ.e ka.ɡo ɕi.pʰʌ.jo]", exVi:"Tôi muốn đi đến sân bay." },

    { id:"v_korean", hangul:"한국어", ipa:"[han.ɡu.ɡʌ]", rom:"han-gu-geo", meaning:"Tiếng Hàn Quốc", pos:"Danh từ", topic:"Học & Làm", hook:"한국 (Hàn Quốc) + 어 (Ngữ). Liên âm: 국 + 어 -> [ɡu.ɡʌ].", exKo:"한국어를 공부해요.", exIPA:"[han.ɡu.ɡʌ.ɾɯl koŋ.bu.hɛ.jo]", exVi:"Tôi học tiếng Hàn." },
    { id:"v_friend", hangul:"친구", ipa:"[tɕʰin.ɡu]", rom:"chin-gu", meaning:"Bạn bè", pos:"Danh từ", topic:"Học & Làm", hook:"Âm Hán-Hàn: 친 (Thân) + 구 (Cựu) = Bạn thân.", exKo:"친구를 만나요.", exIPA:"[tɕʰin.ɡu.ɾɯl man.na.jo]", exVi:"Tôi gặp bạn." },
    { id:"v_company", hangul:"회사", ipa:"[hwe.sa]", rom:"hoe-sa", meaning:"Công ty", pos:"Danh từ", topic:"Học & Làm", hook:"Âm Hán-Hàn: 회 (Hội) + 사 (Xã) = Công ty.", exKo:"회사에 가요.", exIPA:"[hwe.sa.e ka.jo]", exVi:"Tôi đi đến công ty." },

    { id:"v_today", hangul:"오늘", ipa:"[o.nɯl]", rom:"o-neul", meaning:"Hôm nay", pos:"Danh từ", topic:"Sinh hoạt", hook:"Đọc nhẹ 'ô-nưl' -> Hôm nay.", exKo:"오늘 날씨가 좋아요.", exIPA:"[o.nɯl nal.ɕ͈i.ɡa tɕo.a.jo]", exVi:"Hôm nay thời tiết đẹp." },
    { id:"v_home", hangul:"집", ipa:"[tɕip̚]", rom:"jip", meaning:"Nhà", pos:"Danh từ", topic:"Sinh hoạt", hook:"Ngắn gọn 1 âm tiết, khép môi ở cuối [p̚].", exKo:"집에 가고 싶어요.", exIPA:"[tɕi.be ka.ɡo ɕi.pʰʌ.jo]", exVi:"Tôi muốn về nhà." },
    { id:"v_happy", hangul:"행복해요", ipa:"[hɛŋ.bo.kʰɛ.jo]", rom:"haeng-bo-kae-yo", meaning:"Hạnh phúc", pos:"Tính từ", topic:"Sinh hoạt", hook:"Âm Hán-Hàn: 행복 (Hạnh phúc) + 해요. ㄱ+ㅎ gộp thành ㅋ [kʰ]!", exKo:"지금 정말 행복해요.", exIPA:"[tɕi.ɡɯm tɕʌŋ.mal hɛŋ.bo.kʰɛ.jo]", exVi:"Bây giờ tôi thật sự rất hạnh phúc." }
  ],

  subjects: [
    { id:"s_i", ko:"저는", vi:"Tôi" },
    { id:"s_friend", ko:"친구는", vi:"Bạn của tôi" },
    { id:"s_we", ko:"우리는", vi:"Chúng tôi" },
    { id:"s_today", ko:"오늘은", vi:"Hôm nay (tôi)" }
  ],

  objects: [
    { id:"o_coffee", ko:"커피를", vi:"cà phê", tag:"drink" },
    { id:"o_water", ko:"물을", vi:"nước", tag:"drink" },
    { id:"o_rice", ko:"밥을", vi:"cơm", tag:"food" },
    { id:"o_korean", ko:"한국어를", vi:"tiếng Hàn", tag:"study" },
    { id:"o_book", ko:"책을", vi:"sách", tag:"read" },
    { id:"o_friend", ko:"친구를", vi:"bạn bè", tag:"meet" },
    { id:"o_home", ko:"집에", vi:"về nhà", tag:"place" },
    { id:"o_cafe", ko:"카페에", vi:"đến quán cà phê", tag:"place" }
  ],

  verbs: [
    { id:"vb_drink", dict:"마시다", present:"마셔요", past:"마셨어요", want:"마시고 싶어요", request:"마시세요", vi:"uống", tags:["drink"] },
    { id:"vb_eat", dict:"먹다", present:"먹어요", past:"먹었어요", want:"먹고 싶어요", request:"드세요", vi:"ăn", tags:["food"] },
    { id:"vb_study", dict:"공부하다", present:"공부해요", past:"공부했어요", want:"공부하고 싶어요", request:"공부하세요", vi:"học", tags:["study"] },
    { id:"vb_read", dict:"읽다", present:"읽어요", past:"읽었어요", want:"읽고 싶어요", request:"읽으세요", vi:"đọc", tags:["read"] },
    { id:"vb_meet", dict:"만나다", present:"만나요", past:"만났어요", want:"만나고 싶어요", request:"만나세요", vi:"gặp", tags:["meet"] },
    { id:"vb_go", dict:"가다", present:"가요", past:"갔어요", want:"가고 싶어요", request:"가세요", vi:"đi", tags:["place"] },
    { id:"vb_like", dict:"좋아하다", present:"좋아해요", past:"좋아했어요", want:"좋아하고 싶어요", request:"좋아하세요", vi:"thích", tags:["drink","food","study","read","meet"] },
    { id:"vb_buy", dict:"사다", present:"사요", past:"샀어요", want:"사고 싶어요", request:"사세요", vi:"mua", tags:["drink","food","read"] }
  ],

  tenses: [
    { id:"present", label:"Hiện tại (-아/어요)", prefix:"" },
    { id:"past", label:"Đã làm (-았/었어요)", prefix:"đã " },
    { id:"want", label:"Muốn (-고 싶어요)", prefix:"muốn " },
    { id:"request", label:"Hãy (-(으)세요)", prefix:"hãy " }
  ],

  conversationTopics: ["Quán cà phê", "Nhà hàng", "Mua sắm", "Hỏi đường", "Làm quen", "Cần giúp đỡ"],

  dailySentences: [
    { id:"ds_cafe_1", topic:"Quán cà phê", ko:"아이스 아메리카노 한 잔 주세요.", ipa:"[a.i.sɯ a.me.ɾi.kʰa.no han tɕan tɕu.se.jo]", vi:"Cho tôi một ly Americano đá ạ.", chunks:["아이스","아메리카노","한 잔","주세요."], missing:"주세요", cloze:"아이스 아메리카노 한 잔 ______.", tip:"Cấu trúc '[Đồ uống] + [Số lượng] 잔 주세요' dùng gọi món ở mọi quán cà phê Hàn Quốc." },
    { id:"ds_cafe_2", topic:"Quán cà phê", ko:"여기서 마시고 갈게요.", ipa:"[jʌ.ɡi.sʌ ma.ɕi.ɡo kal.k͈e.jo]", vi:"Tôi sẽ uống tại quán ạ.", chunks:["여기서","마시고","갈게요."], missing:"여기서", cloze:"______ 마시고 갈게요.", tip:"Trả lời khi nhân viên hỏi có uống tại quán không." },
    { id:"ds_cafe_3", topic:"Quán cà phê", ko:"와이파이 비밀번호가 뭐예요?", ipa:"[wa.i.pʰa.i pi.mil.bʌn.ho.ɡa mwʌ.je.jo]", vi:"Mật khẩu Wi-Fi là gì vậy ạ?", chunks:["와이파이","비밀번호가","뭐예요?"], missing:"비밀번호가", cloze:"와이파이 ______ 뭐예요?", tip:"비밀번호 = mật khẩu." },

    { id:"ds_rest_1", topic:"Nhà hàng", ko:"여기요, 주문할게요!", ipa:"[jʌ.ɡi.jo, tɕu.mun.hal.k͈e.jo]", vi:"Anh/chị ơi, cho tôi gọi món!", chunks:["여기요,","주문할게요!"], missing:"주문할게요", cloze:"여기요, ______!", tip:"'여기요!' là cách gọi nhân viên phục vụ tự nhiên nhất." },
    { id:"ds_rest_2", topic:"Nhà hàng", ko:"안 맵게 해 주세요.", ipa:"[an mɛp̚.k͈e hɛ tɕu.se.jo]", vi:"Làm ơn làm không cay giúp tôi ạ.", chunks:["안","맵게","해","주세요."], missing:"맵게", cloze:"안 ______ 해 주세요.", tip:"안 + tính từ = không... Nếu muốn cay ít, nói '덜 맵게 해 주세요'." },
    { id:"ds_rest_3", topic:"Nhà hàng", ko:"계산서 좀 주세요.", ipa:"[ke.san.sʌ tɕom tɕu.se.jo]", vi:"Cho tôi xin hóa đơn thanh toán ạ.", chunks:["계산서","좀","주세요."], missing:"계산서", cloze:"______ 좀 주세요.", tip:"Thêm '좀' giúp câu yêu cầu lịch sự hơn." },

    { id:"ds_shop_1", topic:"Mua sắm", ko:"이거 얼마예요?", ipa:"[i.ɡʌ ʌl.ma.je.jo]", vi:"Cái này bao nhiêu tiền ạ?", chunks:["이거","얼마예요?"], missing:"얼마예요", cloze:"이거 ______?", tip:"Chỉ tay vào món đồ và hỏi '이거 얼마예요?'." },
    { id:"ds_shop_2", topic:"Mua sắm", ko:"다른 색깔 있어요?", ipa:"[ta.ɾɯn sɛk̚.k͈al i.s͈ʌ.jo]", vi:"Có màu khác không ạ?", chunks:["다른","색깔","있어요?"], missing:"색깔", cloze:"다른 ______ 있어요?", tip:"Thay '색깔' (màu) bằng '사이즈' (size) để hỏi cỡ khác!" },
    { id:"ds_shop_3", topic:"Mua sắm", ko:"카드 결제 돼요?", ipa:"[kʰa.dɯ kjʌl.tɕ͈e twɛ.jo]", vi:"Thanh toán bằng thẻ được không ạ?", chunks:["카드","결제","돼요?"], missing:"결제", cloze:"카드 ______ 돼요?", tip:"결제 = thanh toán." },

    { id:"ds_dir_1", topic:"Hỏi đường", ko:"실례지만, 지하철역이 어디예요?", ipa:"[ɕil.lje.dʑi.man, tɕi.ha.tɕʰʌ.ɾjʌ.ɡi ʌ.di.je.jo]", vi:"Xin lỗi cho hỏi, ga tàu điện ngầm ở đâu ạ?", chunks:["실례지만,","지하철역이","어디예요?"], missing:"실례지만", cloze:"______, 지하철역이 어디예요?", tip:"Mở đầu bằng '실례지만' cực kỳ lịch sự." },
    { id:"ds_dir_2", topic:"Hỏi đường", ko:"여기서 멀어요?", ipa:"[jʌ.ɡi.sʌ mʌ.ɾʌ.jo]", vi:"Từ đây đến đó có xa không ạ?", chunks:["여기서","멀어요?"], missing:"멀어요", cloze:"여기서 ______?", tip:"Nếu hỏi 'có gần không?', thay bằng '가까워요?'." },

    { id:"ds_intro_1", topic:"Làm quen", ko:"저는 베트남에서 왔어요.", ipa:"[tɕʌ.nɯn pe.tʰɯ.na.me.sʌ wa.s͈ʌ.jo]", vi:"Tôi đến từ Việt Nam.", chunks:["저는","베트남에서","왔어요."], missing:"베트남에서", cloze:"저는 ______ 왔어요.", tip:"베트남 = Việt Nam." },
    { id:"ds_intro_2", topic:"Làm quen", ko:"한국어를 조금 할 줄 알아요.", ipa:"[han.ɡu.ɡʌ.ɾɯl tɕo.ɡɯm hal tɕ͈ul a.ɾa.jo]", vi:"Tôi biết nói tiếng Hàn một chút ạ.", chunks:["한국어를","조금","할 줄","알아요."], missing:"조금", cloze:"한국어를 ______ 할 줄 알아요.", tip:"조금 = một chút." },

    { id:"ds_help_1", topic:"Cần giúp đỡ", ko:"천천히 말씀해 주세요.", ipa:"[tɕʰʌn.tɕʰʌn.hi mal.s͈ɯm.hɛ tɕu.se.jo]", vi:"Xin hãy nói chậm lại giúp tôi ạ.", chunks:["천천히","말씀해","주세요."], missing:"천천히", cloze:"______ 말씀해 주세요.", tip:"Câu cứu cánh khi người Hàn nói quá nhanh!" },
    { id:"ds_help_2", topic:"Cần giúp đỡ", ko:"다시 한 번 말해 주세요.", ipa:"[ta.ɕi han bʌn mal.hɛ tɕu.se.jo]", vi:"Làm ơn nói lại một lần nữa ạ.", chunks:["다시","한 번","말해","주세요."], missing:"다시", cloze:"______ 한 번 말해 주세요.", tip:"다시 = lại, 한 번 = một lần." }
  ]
};
