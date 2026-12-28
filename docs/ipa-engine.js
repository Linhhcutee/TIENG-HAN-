// Engine chuyển đổi Hangul -> IPA & Romanization (tự động liên âm, mũi hóa, trung hòa batchim)
window.HangulIPAEngine = (() => {
  const choseongList = ["ㄱ","ㄲ","ㄴ","ㄷ","ㄸ","ㄹ","ㅁ","ㅂ","ㅃ","ㅅ","ㅆ","ㅇ","ㅈ","ㅉ","ㅊ","ㅋ","ㅌ","ㅍ","ㅎ"];
  const jungseongList = ["ㅏ","ㅐ","ㅑ","ㅒ","ㅓ","ㅔ","ㅕ","ㅖ","ㅗ","ㅘ","ㅙ","ㅚ","ㅛ","ㅜ","ㅝ","ㅞ","ㅟ","ㅠ","ㅡ","ㅢ","ㅣ"];
  const jongseongList = ["","ㄱ","ㄲ","ㄳ","ㄴ","ㄵ","ㄶ","ㄷ","ㄹ","ㄺ","ㄻ","ㄼ","ㄽ","ㄾ","ㄿ","ㅀ","ㅁ","ㅂ","ㅄ","ㅅ","ㅆ","ㅇ","ㅈ","ㅊ","ㅋ","ㅌ","ㅍ","ㅎ"];

  const initialIPA = ["k","k͈","n","t","t͈","ɾ","m","p","p͈","s","s͈","","tɕ","tɕ͈","tɕʰ","kʰ","tʰ","pʰ","h"];
  const voicedInitialIPA = ["ɡ","k͈","n","d","t͈","ɾ","m","b","p͈","s","s͈","","dʑ","tɕ͈","tɕʰ","kʰ","tʰ","pʰ","ɦ"];
  const vowelIPA = ["a","ɛ","ja","jɛ","ʌ","e","jʌ","je","o","wa","wɛ","we","jo","u","wʌ","we","wi","ju","ɯ","ɰi","i"];
  const finalIPA = ["","k̚","k̚","k̚","n","n","n","t̚","l","k̚","m","l","l","l","p̚","l","m","p̚","p̚","t̚","t̚","ŋ","t̚","t̚","k̚","t̚","p̚","t̚"];

  const initialRom = ["g","kk","n","d","tt","r","m","b","pp","s","ss","","j","jj","ch","k","t","p","h"];
  const vowelRom = ["a","ae","ya","yae","eo","e","yeo","ye","o","wa","wae","oe","yo","u","wo","we","wi","yu","eu","ui","i"];
  const finalRom = ["","k","k","k","n","n","n","t","l","k","m","l","l","l","p","l","m","p","p","t","t","ng","t","t","k","t","p","t"];

  const jongToChoMap = {1:0, 2:1, 4:2, 7:3, 8:5, 16:6, 17:7, 19:9, 20:10, 22:12, 23:14, 24:15, 25:16, 26:17, 27:18};

  function composeSyllable(cho, jung, jong = 0) {
    if (cho < 0 || cho >= 19 || jung < 0 || jung >= 21 || jong < 0 || jong >= 28) return "";
    return String.fromCharCode(0xAC00 + (cho * 21 * 28) + (jung * 28) + jong);
  }

  function decompose(ch) {
    const code = ch.charCodeAt(0);
    if (code < 0xAC00 || code > 0xD7A3) return null;
    const offset = code - 0xAC00;
    return {
      cho: Math.floor(offset / (21 * 28)),
      jung: Math.floor((offset % (21 * 28)) / 28),
      jong: offset % 28
    };
  }

  function convertWordToIPA(word) {
    const chars = Array.from(word);
    const working = chars.map(decompose);

    for (let i = 0; i < working.length - 1; i++) {
      const curr = working[i];
      const next = working[i + 1];
      if (!curr || !next) continue;

      if (curr.jong !== 0 && curr.jong !== 21 && next.cho === 11 && jongToChoMap[curr.jong] !== undefined) {
        next.cho = jongToChoMap[curr.jong];
        curr.jong = 0;
        continue;
      }
      if ((curr.jong === 17 || curr.jong === 26) && (next.cho === 2 || next.cho === 6)) {
        curr.jong = 16; continue;
      }
      if ((curr.jong === 1 || curr.jong === 2 || curr.jong === 24) && (next.cho === 2 || next.cho === 6)) {
        curr.jong = 21; continue;
      }
      if ([7,19,20,22,23,25].includes(curr.jong) && (next.cho === 2 || next.cho === 6)) {
        curr.jong = 4; continue;
      }
      if (curr.jong === 4 && next.cho === 5) {
        curr.jong = 8; continue;
      }
      if (curr.jong === 8 && next.cho === 2) {
        next.cho = 5; continue;
      }
    }

    const parts = [];
    for (let i = 0; i < working.length; i++) {
      const p = working[i];
      if (!p) {
        if (["?", "!", ".", ","].includes(chars[i]) && parts.length > 0) {
          parts[parts.length - 1] += chars[i];
        }
        continue;
      }
      const prev = i > 0 ? working[i - 1] : null;
      const isVoiced = prev && [0, 4, 8, 16, 21].includes(prev.jong);
      const c = isVoiced ? voicedInitialIPA[p.cho] : initialIPA[p.cho];
      const v = vowelIPA[p.jung];
      let f = finalIPA[p.jong];
      if (p.jong === 8 && i + 1 < working.length && working[i + 1] && working[i + 1].cho === 5) {
        f = "l";
      }
      parts.push(c + v + f);
    }
    return parts.join(".");
  }

  function toIPA(text) {
    const words = text.trim().split(/\s+/).filter(Boolean);
    if (!words.length) return "[]";
    return `[${words.map(convertWordToIPA).join(" ")}]`;
  }

  function toRomanization(text) {
    const words = text.trim().split(/\s+/).filter(Boolean);
    return words.map(w => {
      const out = [];
      for (const ch of w) {
        const p = decompose(ch);
        if (p) out.push(initialRom[p.cho] + vowelRom[p.jung] + finalRom[p.jong]);
        else out.push(ch);
      }
      return out.join("-").replace(/-(?=[?!.,])/g, "");
    }).join(" ");
  }

  return { choseongList, jungseongList, jongseongList, composeSyllable, toIPA, toRomanization };
})();
