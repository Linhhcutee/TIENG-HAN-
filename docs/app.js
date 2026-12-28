(() => {
  const IPA = window.HangulIPAEngine;
  const Data = window.KoreanData;

  const state = {
    activeTab: "ipa",
    slowMode: false,
    ipaSubMode: "chart", // chart | mixer
    selectedIPACat: Data.ipaCategories[0],
    selectedIPAChar: Data.ipaCharacters[0],
    mixCho: 0, mixJung: 0, mixJong: 0,

    vocabTopic: "Tất cả",
    vocabOnlyUnmastered: false,
    vocabSearch: "",

    builderMode: "sov", // sov | word | saved
    subjIdx: 0, objIdx: 0, verbIdx: 0, tenseIdx: 2,

    practiceTopic: Data.conversationTopics[0],
    practiceMode: "listen", // listen | puzzle | cloze

    masteredWords: new Set(JSON.parse(localStorage.getItem("hanipa_words") || "[]")),
    masteredSentences: new Set(JSON.parse(localStorage.getItem("hanipa_sents") || "[]")),
    savedSentences: JSON.parse(localStorage.getItem("hanipa_saved") || JSON.stringify([
      { ko: "저는 커피를 마시고 싶어요.", ipa: "[tɕʌ.nɯn kʰʌ.pʰi.ɾɯl ma.ɕi.ɡo ɕi.pʰʌ.jo.]", vi: "Tôi muốn uống cà phê.", note: "Mẫu câu quán cà phê" },
      { ko: "한국어를 열심히 공부해요.", ipa: "[han.ɡu.ɡʌ.ɾɯl jʌl.ɕ͈im.hi koŋ.bu.hɛ.jo.]", vi: "Tôi học tiếng Hàn chăm chỉ.", note: "Luyện mỗi ngày" }
    ]))
  };

  function saveState() {
    localStorage.setItem("hanipa_words", JSON.stringify([...state.masteredWords]));
    localStorage.setItem("hanipa_sents", JSON.stringify([...state.masteredSentences]));
    localStorage.setItem("hanipa_saved", JSON.stringify(state.savedSentences));
  }

  function speak(text, forceSlow = null) {
    if (!("speechSynthesis" in window)) return;
    window.speechSynthesis.cancel();
    const utt = new SpeechSynthesisUtterance(text);
    utt.lang = "ko-KR";
    const useSlow = forceSlow !== null ? forceSlow : state.slowMode;
    utt.rate = useSlow ? 0.62 : 0.95;
    window.speechSynthesis.speak(utt);
  }

  function addSavedSentence(ko, vi, note = "") {
    const clean = ko.trim();
    if (!clean) return;
    if (!state.savedSentences.some(s => s.ko === clean)) {
      state.savedSentences.unshift({ ko: clean, ipa: IPA.toIPA(clean), vi, note });
      saveState();
    }
  }

  // --- Navigation ---
  const titles = {
    ipa: "Học IPA Tiếng Hàn",
    vocab: "Từ Vựng & Mẹo Nhớ",
    builder: "Tạo Câu Tiếng Hàn",
    practice: "Luyện Giao Tiếp"
  };

  document.querySelectorAll(".tab-btn").forEach(btn => {
    btn.addEventListener("click", () => {
      state.activeTab = btn.dataset.tab;
      document.querySelectorAll(".tab-btn").forEach(b => b.classList.toggle("active", b === btn));
      document.querySelectorAll(".tab-view").forEach(v => v.classList.toggle("active", v.id === `tab-${state.activeTab}`));
      document.getElementById("page-title").textContent = titles[state.activeTab];
      renderActiveTab();
    });
  });

  const btnSpeed = document.getElementById("btn-speed");
  btnSpeed.addEventListener("click", () => {
    state.slowMode = !state.slowMode;
    btnSpeed.textContent = state.slowMode ? "🐢 0.65x (Bật)" : "🐇 1.0x";
    btnSpeed.classList.toggle("active-slow", state.slowMode);
  });
  btnSpeed.textContent = "🐇 1.0x";

  // --- Quick IPA Modal ---
  const modalQuick = document.getElementById("modal-quick-ipa");
  const quickInput = document.getElementById("quick-ipa-input");
  const quickResult = document.getElementById("quick-ipa-result");

  function updateQuickIPA() {
    const val = quickInput.value.trim();
    if (!val) {
      quickResult.innerHTML = "<span style='color:#6B7280'>Nhập chữ tiếng Hàn để xem IPA...</span>";
      return;
    }
    quickResult.innerHTML = `
      <div style="font-size:12px;font-weight:700;color:var(--indigo)">Phiên âm IPA</div>
      <div style="font-size:20px;font-weight:800;font-family:monospace;margin:4px 0">${IPA.toIPA(val)}</div>
      <div style="font-size:13px;color:var(--muted)">Đọc gần đúng: ${IPA.toRomanization(val)}</div>
    `;
  }

  document.getElementById("btn-quick-ipa").addEventListener("click", () => {
    updateQuickIPA();
    modalQuick.classList.remove("hidden");
  });
  document.getElementById("close-quick-ipa").addEventListener("click", () => modalQuick.classList.add("hidden"));
  quickInput.addEventListener("input", updateQuickIPA);
  document.getElementById("quick-speak-normal").addEventListener("click", () => speak(quickInput.value, false));
  document.getElementById("quick-speak-slow").addEventListener("click", () => speak(quickInput.value, true));
  document.getElementById("quick-save-btn").addEventListener("click", () => {
    const ko = quickInput.value.trim();
    const vi = document.getElementById("quick-ipa-meaning").value.trim() || "(Câu tự tra IPA)";
    if (!ko) return;
    addSavedSentence(ko, vi, "Từ công cụ tra IPA");
    const btn = document.getElementById("quick-save-btn");
    btn.textContent = "✅ Đã lưu vào sổ câu!";
    setTimeout(() => { btn.textContent = "🔖 Lưu vào sổ câu"; }, 1500);
  });

  // --- Study Modal ---
  const modalStudy = document.getElementById("modal-study");
  const studyTitle = document.getElementById("study-modal-title");
  const studyBody = document.getElementById("study-modal-body");
  document.getElementById("close-study-modal").addEventListener("click", () => {
    modalStudy.classList.add("hidden");
    renderActiveTab();
  });

  // --- Tab 1: IPA & Ghép âm ---
  function renderIPATab() {
    const root = document.getElementById("tab-ipa");
    const chars = Data.ipaCharacters.filter(c => c.category === state.selectedIPACat);
    const cur = state.selectedIPAChar;
    const mixed = IPA.composeSyllable(state.mixCho, state.mixJung, state.mixJong);

    root.innerHTML = `
      <div class="segmented">
        <button data-mode="chart" class="${state.ipaSubMode === 'chart' ? 'active' : ''}">Bảng Âm & IPA</button>
        <button data-mode="mixer" class="${state.ipaSubMode === 'mixer' ? 'active' : ''}">Ghép Âm Trực Quan</button>
      </div>
      ${state.ipaSubMode === "chart" ? `
        <div class="h-scroll">
          ${Data.ipaCategories.map(cat => `
            <button class="chip ${cat === state.selectedIPACat ? 'active' : ''}" data-cat="${cat}">${cat}</button>
          `).join("")}
        </div>
        <div class="card">
          <div class="ipa-hero">
            <div class="ipa-box">${cur.hangul}</div>
            <div>
              <div style="font-weight:800;font-size:16px">${cur.name}</div>
              <div style="margin:6px 0">
                <span class="ipa-badge">IPA: ${cur.ipa}</span>
                <span style="font-size:13px;color:var(--muted);margin-left:6px">(${cur.rom})</span>
              </div>
              <div class="btn-row">
                <button class="btn primary" id="ipa-play-ex">🔊 Nghe mẫu</button>
                <button class="btn soft-orange" id="ipa-play-slow">🐢 Chậm</button>
              </div>
            </div>
          </div>
          <div class="tip-box" style="margin-top:12px">
            <strong>💡 Mẹo phát âm cho người Việt:</strong><br/>${cur.tip}<br/><br/>
            <strong>👄 Khẩu hình:</strong> ${cur.mouth}
          </div>
          <div style="margin-top:10px;display:flex;justify-content:space-between;align-items:center;background:var(--indigo-soft);padding:10px 12px;border-radius:12px">
            <div>
              <div style="font-weight:700;font-size:15px">Ví dụ: ${cur.exWord} <span class="ipa-badge">${cur.exIPA}</span></div>
              <div style="font-size:12px;color:var(--muted)">Nghĩa: ${cur.exMeaning}</div>
            </div>
            <button class="btn primary" id="ipa-play-word">▶️</button>
          </div>
        </div>
        <div class="ipa-grid">
          ${chars.map(c => `
            <button class="ipa-cell ${c.id === cur.id ? 'active' : ''}" data-char="${c.id}">
              <span class="hg">${c.hangul}</span>
              <span class="sym">${c.ipa}</span>
            </button>
          `).join("")}
        </div>
      ` : `
        <div class="card" style="text-align:center">
          <div style="font-size:12px;font-weight:700;color:var(--muted)">Âm tiết ghép được</div>
          <div style="font-size:74px;font-weight:800;color:var(--indigo);line-height:1.1">${mixed}</div>
          <div style="margin:8px 0 12px">
            <span class="ipa-badge" style="font-size:16px">IPA: ${IPA.toIPA(mixed)}</span>
            <span style="font-size:14px;color:var(--muted);margin-left:8px">[${IPA.toRomanization(mixed)}]</span>
          </div>
          <div class="btn-row" style="justify-content:center">
            <button class="btn primary" id="mix-play">🔊 Phát âm</button>
            <button class="btn soft-orange" id="mix-play-slow">🐢 Đọc chậm</button>
          </div>
        </div>
        <div>
          <div class="field-label">1. Phụ âm đầu (초성)</div>
          <div class="h-scroll">
            ${IPA.choseongList.map((ch, i) => `<button class="mixer-btn ${i === state.mixCho ? 'active-indigo' : ''}" data-cho="${i}">${ch}</button>`).join("")}
          </div>
        </div>
        <div>
          <div class="field-label">2. Nguyên âm (중성)</div>
          <div class="h-scroll">
            ${IPA.jungseongList.map((ch, i) => `<button class="mixer-btn ${i === state.mixJung ? 'active-teal' : ''}" data-jung="${i}">${ch}</button>`).join("")}
          </div>
        </div>
        <div>
          <div class="field-label">3. Phụ âm cuối / Batchim (종성)</div>
          <div class="h-scroll">
            ${IPA.jongseongList.map((ch, i) => `<button class="mixer-btn ${i === state.mixJong ? 'active-orange' : ''}" data-jong="${i}">${i === 0 ? 'Không' : ch}</button>`).join("")}
          </div>
        </div>
      `}
    `;

    root.querySelectorAll(".segmented button").forEach(b => b.addEventListener("click", () => {
      state.ipaSubMode = b.dataset.mode; renderIPATab();
    }));
    root.querySelectorAll("[data-cat]").forEach(b => b.addEventListener("click", () => {
      state.selectedIPACat = b.dataset.cat;
      state.selectedIPAChar = Data.ipaCharacters.find(c => c.category === state.selectedIPACat);
      renderIPATab();
    }));
    root.querySelectorAll("[data-char]").forEach(b => b.addEventListener("click", () => {
      state.selectedIPAChar = Data.ipaCharacters.find(c => c.id === b.dataset.char);
      speak(state.selectedIPAChar.exWord);
      renderIPATab();
    }));
    const playEx = root.querySelector("#ipa-play-ex");
    if (playEx) playEx.addEventListener("click", () => speak(cur.exWord));
    const playSlow = root.querySelector("#ipa-play-slow");
    if (playSlow) playSlow.addEventListener("click", () => speak(cur.exWord, true));
    const playWord = root.querySelector("#ipa-play-word");
    if (playWord) playWord.addEventListener("click", () => speak(cur.exWord));

    const mixPlay = root.querySelector("#mix-play");
    if (mixPlay) mixPlay.addEventListener("click", () => speak(mixed, false));
    const mixSlow = root.querySelector("#mix-play-slow");
    if (mixSlow) mixSlow.addEventListener("click", () => speak(mixed, true));
    root.querySelectorAll("[data-cho]").forEach(b => b.addEventListener("click", () => {
      state.mixCho = Number(b.dataset.cho); speak(IPA.composeSyllable(state.mixCho, state.mixJung, state.mixJong)); renderIPATab();
    }));
    root.querySelectorAll("[data-jung]").forEach(b => b.addEventListener("click", () => {
      state.mixJung = Number(b.dataset.jung); speak(IPA.composeSyllable(state.mixCho, state.mixJung, state.mixJong)); renderIPATab();
    }));
    root.querySelectorAll("[data-jong]").forEach(b => b.addEventListener("click", () => {
      state.mixJong = Number(b.dataset.jong); speak(IPA.composeSyllable(state.mixCho, state.mixJung, state.mixJong)); renderIPATab();
    }));
  }

  // --- Tab 2: Từ vựng & Flashcard ---
  function renderVocabTab() {
    const root = document.getElementById("tab-vocab");
    const filtered = Data.vocabulary.filter(w => {
      const mTopic = state.vocabTopic === "Tất cả" || w.topic === state.vocabTopic;
      const mMaster = !state.vocabOnlyUnmastered || !state.masteredWords.has(w.id);
      const q = state.vocabSearch.toLowerCase();
      const mSearch = !q || w.hangul.toLowerCase().includes(q) || w.meaning.toLowerCase().includes(q) || w.rom.toLowerCase().includes(q);
      return mTopic && mMaster && mSearch;
    });

    const pct = Math.round((state.masteredWords.size / Data.vocabulary.length) * 100);

    root.innerHTML = `
      <div class="card">
        <div style="display:flex;justify-content:space-between;font-weight:700;font-size:14px">
          <span style="color:var(--indigo)">✨ Tiến độ thuộc từ mới</span>
          <span>${state.masteredWords.size}/${Data.vocabulary.length} từ (${pct}%)</span>
        </div>
        <div class="progress-track"><div class="progress-fill" style="width:${pct}%"></div></div>
      </div>

      <input id="vocab-search" type="text" placeholder="🔍 Tìm tiếng Hàn hoặc nghĩa tiếng Việt..." value="${state.vocabSearch}" />

      <div class="h-scroll">
        ${["Tất cả", ...Data.vocabTopics].map(t => `<button class="chip ${t === state.vocabTopic ? 'active' : ''}" data-vtopic="${t}">${t}</button>`).join("")}
      </div>

      <div style="display:flex;justify-content:space-between;align-items:center">
        <label style="font-size:13px;font-weight:600;display:flex;align-items:center;gap:6px">
          <input id="vocab-filter-unmastered" type="checkbox" ${state.vocabOnlyUnmastered ? "checked" : ""} /> Chỉ hiện từ chưa thuộc
        </label>
        <button id="btn-start-flashcard" class="btn primary" ${filtered.length === 0 ? "disabled" : ""}>🗂️ Học Flashcard</button>
      </div>

      ${filtered.length === 0 ? `<div class="card" style="text-align:center;color:var(--muted)">Bạn đã thuộc hết các từ trong mục này!</div>` :
        filtered.map(w => {
          const done = state.masteredWords.has(w.id);
          return `
            <div class="card" style="border:${done ? '1.5px solid rgba(22,163,74,0.35)' : 'none'}">
              <div style="display:flex;justify-content:space-between;align-items:flex-start;gap:10px">
                <div>
                  <div style="display:flex;align-items:center;gap:8px;flex-wrap:wrap">
                    <span style="font-size:22px;font-weight:800">${w.hangul}</span>
                    <span class="ipa-badge">${w.ipa}</span>
                  </div>
                  <div style="font-size:16px;font-weight:700;margin-top:4px">${w.meaning}</div>
                  <div style="font-size:12px;color:var(--muted)">${w.pos} • [${w.rom}]</div>
                </div>
                <div style="display:flex;gap:6px">
                  <button class="btn outline" data-vspeak="${w.hangul}">🔊</button>
                  <button class="btn ${done ? 'green' : 'outline'}" data-vtoggle="${w.id}">${done ? '✓' : '○'}</button>
                </div>
              </div>
              <div class="tip-box" style="margin-top:10px">💡 ${w.hook}</div>
              <div style="margin-top:10px;background:var(--indigo-soft);padding:10px;border-radius:12px">
                <div style="display:flex;justify-content:space-between;align-items:center">
                  <strong style="font-size:14px">${w.exKo}</strong>
                  <button class="btn primary" style="padding:5px 9px" data-vspeak="${w.exKo}">▶️</button>
                </div>
                <div style="font-size:12px;font-family:monospace;color:var(--orange);margin-top:2px">${w.exIPA}</div>
                <div style="font-size:12px;color:var(--muted);margin-top:2px">→ ${w.exVi}</div>
              </div>
            </div>
          `;
        }).join("")}
    `;

    const searchEl = root.querySelector("#vocab-search");
    searchEl.addEventListener("input", e => { state.vocabSearch = e.target.value; renderVocabTab(); });
    root.querySelectorAll("[data-vtopic]").forEach(b => b.addEventListener("click", () => { state.vocabTopic = b.dataset.vtopic; renderVocabTab(); }));
    root.querySelector("#vocab-filter-unmastered").addEventListener("change", e => { state.vocabOnlyUnmastered = e.target.checked; renderVocabTab(); });
    root.querySelectorAll("[data-vspeak]").forEach(b => b.addEventListener("click", () => speak(b.dataset.vspeak)));
    root.querySelectorAll("[data-vtoggle]").forEach(b => b.addEventListener("click", () => {
      const id = b.dataset.vtoggle;
      if (state.masteredWords.has(id)) state.masteredWords.delete(id); else state.masteredWords.add(id);
      saveState(); renderVocabTab();
    }));
    const fcBtn = root.querySelector("#btn-start-flashcard");
    if (fcBtn) fcBtn.addEventListener("click", () => openFlashcards(filtered));
  }

  function openFlashcards(words) {
    if (!words.length) return;
    let idx = 0;
    let flipped = false;
    studyTitle.textContent = "Ôn Flashcard";
    modalStudy.classList.remove("hidden");

    function draw() {
      const w = words[idx];
      speak(w.hangul);
      studyBody.innerHTML = `
        <div style="text-align:center;font-size:13px;font-weight:700;color:var(--muted);margin-bottom:10px">Thẻ ${idx + 1} / ${words.length}</div>
        <div class="flashcard" id="fc-card">
          ${!flipped ? `
            <span class="chip active" style="font-size:11px;padding:4px 10px">${w.topic}</span>
            <div style="font-size:48px;font-weight:800">${w.hangul}</div>
            <span class="ipa-badge" style="font-size:16px">${w.ipa}</span>
            <button class="btn primary" id="fc-listen">🔊 Nghe phát âm</button>
            <div style="font-size:12px;color:var(--muted);margin-top:8px">Chạm vào thẻ để lật xem nghĩa</div>
          ` : `
            <div style="font-size:26px;font-weight:800">${w.meaning}</div>
            <div class="tip-box">${w.hook}</div>
            <div style="font-size:15px;font-weight:700;margin-top:6px">${w.exKo}</div>
            <div style="font-size:12px;font-family:monospace;color:var(--orange)">${w.exIPA}</div>
            <div style="font-size:13px;color:var(--muted)">${w.exVi}</div>
            <button class="btn outline" id="fc-listen-ex">▶️ Nghe câu ví dụ</button>
          `}
        </div>
        <div class="btn-row" style="margin-top:14px">
          <button class="btn soft-orange flex-1" id="fc-again">↺ Cần ôn lại</button>
          <button class="btn green flex-1" id="fc-done">✓ Đã thuộc!</button>
        </div>
      `;
      studyBody.querySelector("#fc-card").addEventListener("click", e => {
        if (e.target.tagName === "BUTTON") return;
        flipped = !flipped; draw();
      });
      const l1 = studyBody.querySelector("#fc-listen");
      if (l1) l1.addEventListener("click", () => speak(w.hangul));
      const l2 = studyBody.querySelector("#fc-listen-ex");
      if (l2) l2.addEventListener("click", () => speak(w.exKo));
      studyBody.querySelector("#fc-again").addEventListener("click", () => {
        state.masteredWords.delete(w.id); saveState(); flipped = false; idx = (idx + 1) % words.length; draw();
      });
      studyBody.querySelector("#fc-done").addEventListener("click", () => {
        state.masteredWords.add(w.id); saveState(); flipped = false; idx = (idx + 1) % words.length; draw();
      });
    }
    draw();
  }

  // --- Tab 3: Tạo câu S-O-V ---
  function renderBuilderTab() {
    const root = document.getElementById("tab-builder");
    const subj = Data.subjects[state.subjIdx];
    const obj = Data.objects[state.objIdx];
    const compatVerbs = Data.verbs.filter(v => v.tags.includes(obj.tag));
    const verbList = compatVerbs.length ? compatVerbs : Data.verbs;
    const verb = verbList[Math.min(state.verbIdx, verbList.length - 1)];
    const tense = Data.tenses[state.tenseIdx];
    const conjVerb = verb[tense.id];

    const fullKo = tense.id === "request" ? `${obj.ko} ${conjVerb}.` : `${subj.ko} ${obj.ko} ${conjVerb}.`;
    const fullVi = tense.id === "request" ? `Xin hãy ${verb.vi} ${obj.vi}.` : `${subj.vi} ${tense.prefix}${verb.vi} ${obj.vi}.`;

    root.innerHTML = `
      <div class="segmented">
        <button data-bmode="sov" class="${state.builderMode === 'sov' ? 'active' : ''}">Ghép câu S-O-V</button>
        <button data-bmode="word" class="${state.builderMode === 'word' ? 'active' : ''}">Từ mới → Câu</button>
        <button data-bmode="saved" class="${state.builderMode === 'saved' ? 'active' : ''}">Sổ câu (${state.savedSentences.length})</button>
      </div>

      ${state.builderMode === "sov" ? `
        <div class="card">
          <div style="font-size:12px;font-weight:700;color:var(--muted)">Cấu trúc tiếng Hàn: Chủ ngữ + Tân ngữ + Động từ</div>
          <div class="sov-preview">
            ${tense.id !== "request" ? `<span class="sov-tag sov-s">${subj.ko}</span>` : ""}
            <span class="sov-tag sov-o">${obj.ko}</span>
            <span class="sov-tag sov-v">${conjVerb}</span>
          </div>
          <div style="font-family:monospace;font-size:14px;font-weight:700;color:var(--indigo)">${IPA.toIPA(fullKo)}</div>
          <div style="font-size:16px;font-weight:700;margin:6px 0 12px">→ ${fullVi}</div>
          <div class="btn-row">
            <button class="btn primary" id="sov-play">🔊 Nghe câu</button>
            <button class="btn soft-orange" id="sov-slow">🐢 Chậm</button>
            <button class="btn teal" id="sov-save" style="margin-left:auto">🔖 Lưu câu</button>
          </div>
        </div>

        ${tense.id !== "request" ? `
          <div>
            <div class="field-label" style="color:var(--blue)">1. Chọn Chủ ngữ (S)</div>
            <div class="h-scroll">
              ${Data.subjects.map((s, i) => `<button class="block-btn ${i === state.subjIdx ? 'active-blue' : ''}" data-subj="${i}"><span class="k">${s.ko}</span><span class="v">${s.vi}</span></button>`).join("")}
            </div>
          </div>` : ""}

        <div>
          <div class="field-label" style="color:var(--orange)">2. Chọn Tân ngữ / Địa điểm (O)</div>
          <div class="h-scroll">
            ${Data.objects.map((o, i) => `<button class="block-btn ${i === state.objIdx ? 'active-orange' : ''}" data-obj="${i}"><span class="k">${o.ko}</span><span class="v">${o.vi}</span></button>`).join("")}
          </div>
        </div>

        <div>
          <div class="field-label" style="color:var(--green)">3. Chọn Động từ phù hợp (V)</div>
          <div class="h-scroll">
            ${verbList.map((v, i) => `<button class="block-btn ${v.id === verb.id ? 'active-green' : ''}" data-verb="${i}"><span class="k">${v.dict}</span><span class="v">${v.vi}</span></button>`).join("")}
          </div>
        </div>

        <div>
          <div class="field-label" style="color:var(--indigo)">4. Chọn Thì & Sắc thái câu</div>
          <div class="h-scroll">
            ${Data.tenses.map((t, i) => `<button class="block-btn ${i === state.tenseIdx ? 'active-indigo' : ''}" data-tense="${i}"><span class="k">${t.label}</span></button>`).join("")}
          </div>
        </div>
      ` : state.builderMode === "word" ? `
        <p class="hint-text" style="margin:0">Chọn từ mới để luyện câu giao tiếp gắn liền với từ đó:</p>
        ${Data.vocabulary.map(w => `
          <div class="card">
            <div style="display:flex;justify-content:space-between;align-items:center">
              <div><strong style="color:var(--indigo)">${w.hangul}</strong> <span style="color:var(--muted)">(${w.meaning})</span></div>
              <button class="btn outline" data-wsave="${w.id}">🔖 Lưu</button>
            </div>
            <div style="font-size:18px;font-weight:700;margin-top:6px">${w.exKo}</div>
            <div style="font-size:12px;font-family:monospace;color:var(--orange)">${w.exIPA}</div>
            <div style="display:flex;justify-content:space-between;align-items:center;margin-top:6px">
              <span style="font-size:13px;color:var(--muted)">→ ${w.exVi}</span>
              <button class="btn primary" data-wspeak="${w.exKo}">🔊</button>
            </div>
          </div>
        `).join("")}
      ` : `
        ${state.savedSentences.length === 0 ? `<div class="card" style="text-align:center;color:var(--muted)">Chưa có câu nào được lưu.</div>` :
          state.savedSentences.map((s, idx) => `
            <div class="card">
              <div style="display:flex;justify-content:space-between;align-items:flex-start;gap:8px">
                <strong style="font-size:17px">${s.ko}</strong>
                <div style="display:flex;gap:6px">
                  <button class="btn outline" data-sspeak="${s.ko}">🔊</button>
                  <button class="btn danger" data-sdel="${idx}">🗑️</button>
                </div>
              </div>
              <div style="font-size:12px;font-family:monospace;color:var(--orange);margin-top:4px">${s.ipa}</div>
              <div style="font-size:14px;color:var(--muted);margin-top:4px">${s.vi}</div>
              ${s.note ? `<span class="chip" style="margin-top:8px;display:inline-block;background:var(--teal-soft);color:var(--teal);font-size:11px;padding:3px 9px">${s.note}</span>` : ""}
            </div>
          `).join("")}
      `}
    `;

    root.querySelectorAll("[data-bmode]").forEach(b => b.addEventListener("click", () => { state.builderMode = b.dataset.bmode; renderBuilderTab(); }));
    const sp = root.querySelector("#sov-play"); if (sp) sp.addEventListener("click", () => speak(fullKo, false));
    const ss = root.querySelector("#sov-slow"); if (ss) ss.addEventListener("click", () => speak(fullKo, true));
    const sv = root.querySelector("#sov-save"); if (sv) sv.addEventListener("click", () => {
      addSavedSentence(fullKo, fullVi, `Tự ghép: ${tense.label}`);
      sv.textContent = "✓ Đã lưu";
      setTimeout(() => { sv.textContent = "🔖 Lưu câu"; }, 1200);
    });
    root.querySelectorAll("[data-subj]").forEach(b => b.addEventListener("click", () => { state.subjIdx = Number(b.dataset.subj); renderBuilderTab(); }));
    root.querySelectorAll("[data-obj]").forEach(b => b.addEventListener("click", () => { state.objIdx = Number(b.dataset.obj); state.verbIdx = 0; renderBuilderTab(); }));
    root.querySelectorAll("[data-verb]").forEach(b => b.addEventListener("click", () => { state.verbIdx = Number(b.dataset.verb); renderBuilderTab(); }));
    root.querySelectorAll("[data-tense]").forEach(b => b.addEventListener("click", () => { state.tenseIdx = Number(b.dataset.tense); renderBuilderTab(); }));
    root.querySelectorAll("[data-wspeak]").forEach(b => b.addEventListener("click", () => speak(b.dataset.wspeak)));
    root.querySelectorAll("[data-wsave]").forEach(b => b.addEventListener("click", () => {
      const w = Data.vocabulary.find(x => x.id === b.dataset.wsave);
      if (w) { addSavedSentence(w.exKo, w.exVi, `Từ vựng: ${w.hangul}`); b.textContent = "✓ Đã lưu"; }
    }));
    root.querySelectorAll("[data-sspeak]").forEach(b => b.addEventListener("click", () => speak(b.dataset.sspeak)));
    root.querySelectorAll("[data-sdel]").forEach(b => b.addEventListener("click", () => {
      state.savedSentences.splice(Number(b.dataset.sdel), 1); saveState(); renderBuilderTab();
    }));
  }

  // --- Tab 4: Luyện giao tiếp ---
  function renderPracticeTab() {
    const root = document.getElementById("tab-practice");
    const list = Data.dailySentences.filter(s => s.topic === state.practiceTopic);
    const pct = Math.round((state.masteredSentences.size / Data.dailySentences.length) * 100);

    root.innerHTML = `
      <div class="card">
        <div style="display:flex;justify-content:space-between;font-weight:700;font-size:14px">
          <span>🗣️ Đã thuộc ${state.masteredSentences.size}/${Data.dailySentences.length} câu giao tiếp</span>
          <span style="color:var(--indigo)">${pct}%</span>
        </div>
        <div class="progress-track"><div class="progress-fill" style="width:${pct}%"></div></div>
      </div>

      <div class="h-scroll">
        ${Data.conversationTopics.map(t => `<button class="chip ${t === state.practiceTopic ? 'active' : ''}" data-ptopic="${t}">${t}</button>`).join("")}
      </div>

      <div class="segmented">
        <button data-pmode="listen" class="${state.practiceMode === 'listen' ? 'active' : ''}">Nghe & Thuộc</button>
        <button data-pmode="puzzle" class="${state.practiceMode === 'puzzle' ? 'active' : ''}">Xếp câu</button>
        <button data-pmode="cloze" class="${state.practiceMode === 'cloze' ? 'active' : ''}">Điền từ</button>
      </div>

      ${list.map(s => {
        const done = state.masteredSentences.has(s.id);
        return `
          <div class="card" style="border:${done ? '1.5px solid rgba(22,163,74,0.35)' : 'none'}">
            <div style="display:flex;justify-content:space-between;align-items:flex-start;gap:8px">
              <div>
                <div style="font-size:17px;font-weight:800">${s.ko}</div>
                <div style="font-size:12px;font-family:monospace;color:var(--orange);margin-top:3px">${s.ipa}</div>
                <div style="font-size:14px;color:var(--muted);margin-top:4px">${s.vi}</div>
              </div>
              <button class="btn ${done ? 'green' : 'outline'}" data-ptoggle="${s.id}">${done ? '✓' : '○'}</button>
            </div>
            <div class="tip-box" style="margin-top:10px">💡 ${s.tip}</div>
            <div class="btn-row" style="margin-top:10px">
              <button class="btn primary" data-pspeak="${s.ko}">🔊 Nghe</button>
              <button class="btn soft-orange" data-pslow="${s.ko}">🐢 Chậm</button>
              ${state.practiceMode !== "listen" ? `<button class="btn teal" style="margin-left:auto" data-pdrill="${s.id}">🎮 ${state.practiceMode === 'puzzle' ? 'Luyện xếp câu' : 'Luyện điền từ'}</button>` : ""}
            </div>
          </div>
        `;
      }).join("")}
    `;

    root.querySelectorAll("[data-ptopic]").forEach(b => b.addEventListener("click", () => { state.practiceTopic = b.dataset.ptopic; renderPracticeTab(); }));
    root.querySelectorAll("[data-pmode]").forEach(b => b.addEventListener("click", () => { state.practiceMode = b.dataset.pmode; renderPracticeTab(); }));
    root.querySelectorAll("[data-pspeak]").forEach(b => b.addEventListener("click", () => speak(b.dataset.pspeak, false)));
    root.querySelectorAll("[data-pslow]").forEach(b => b.addEventListener("click", () => speak(b.dataset.pslow, true)));
    root.querySelectorAll("[data-ptoggle]").forEach(b => b.addEventListener("click", () => {
      const id = b.dataset.ptoggle;
      if (state.masteredSentences.has(id)) state.masteredSentences.delete(id); else state.masteredSentences.add(id);
      saveState(); renderPracticeTab();
    }));
    root.querySelectorAll("[data-pdrill]").forEach(b => b.addEventListener("click", () => {
      const sent = Data.dailySentences.find(x => x.id === b.dataset.pdrill);
      if (sent) openSentenceDrill(sent, state.practiceMode);
    }));
  }

  function openSentenceDrill(sent, mode) {
    studyTitle.textContent = "Luyện Thuộc Câu";
    modalStudy.classList.remove("hidden");
    let pool = [...sent.chunks].sort(() => Math.random() - 0.5);
    let chosen = [];
    let statusMsg = "";

    function draw() {
      studyBody.innerHTML = `
        <div class="card" style="text-align:center;margin-bottom:14px">
          <div style="font-size:12px;font-weight:700;color:var(--muted)">Hãy nói câu này bằng tiếng Hàn:</div>
          <div style="font-size:19px;font-weight:800;margin:6px 0">${sent.vi}</div>
          <div style="font-size:12px;font-family:monospace;color:var(--orange);margin-bottom:10px">Gợi ý IPA: ${sent.ipa}</div>
          <button class="btn outline" id="drill-hint-audio">🔊 Nghe gợi ý chậm</button>
        </div>

        ${mode === "puzzle" ? `
          <div class="field-label">Câu bạn ghép:</div>
          <div class="chunks-area" id="chosen-area">
            ${chosen.map((c, i) => `<button class="chunk-pill chosen" data-rm="${i}">${c}</button>`).join("")}
          </div>
          <div class="field-label" style="margin-top:12px">Chạm vào các mảnh từ bên dưới:</div>
          <div style="display:flex;flex-wrap:wrap;gap:8px;margin-bottom:14px">
            ${pool.map((c, i) => `<button class="chunk-pill pool" data-add="${i}">${c}</button>`).join("")}
          </div>
          <div class="btn-row">
            <button class="btn outline flex-1" id="drill-reset">↺ Làm lại</button>
            <button class="btn primary flex-1" id="drill-check">Kiểm tra</button>
          </div>
        ` : `
          <div class="card" style="text-align:center;font-size:20px;font-weight:800;margin-bottom:12px">${sent.cloze}</div>
          <input id="cloze-input" type="text" placeholder="Nhập từ còn thiếu (Hangul)..." />
          <div class="btn-row" style="margin-top:12px">
            <button class="btn outline flex-1" id="cloze-hint">Gợi ý từ</button>
            <button class="btn primary flex-1" id="cloze-check">Kiểm tra</button>
          </div>
        `}

        ${statusMsg ? `<div style="text-align:center;font-weight:800;margin-top:14px;color:${statusMsg.startsWith('✅') ? 'var(--green)' : 'var(--red)'}">${statusMsg}</div>` : ""}
      `;

      studyBody.querySelector("#drill-hint-audio").addEventListener("click", () => speak(sent.ko, true));
      if (mode === "puzzle") {
        studyBody.querySelectorAll("[data-add]").forEach(b => b.addEventListener("click", () => {
          chosen.push(pool.splice(Number(b.dataset.add), 1)[0]); statusMsg = ""; draw();
        }));
        studyBody.querySelectorAll("[data-rm]").forEach(b => b.addEventListener("click", () => {
          pool.push(chosen.splice(Number(b.dataset.rm), 1)[0]); statusMsg = ""; draw();
        }));
        studyBody.querySelector("#drill-reset").addEventListener("click", () => {
          pool = [...sent.chunks].sort(() => Math.random() - 0.5); chosen = []; statusMsg = ""; draw();
        });
        studyBody.querySelector("#drill-check").addEventListener("click", () => {
          if (chosen.join(" ") === sent.ko) {
            statusMsg = "✅ Chính xác! Bạn đã thuộc câu này!";
            state.masteredSentences.add(sent.id); saveState(); speak(sent.ko, false);
          } else {
            statusMsg = "❌ Chưa đúng, thử sắp xếp lại nhé!";
          }
          draw();
        });
      } else {
        const inp = studyBody.querySelector("#cloze-input");
        studyBody.querySelector("#cloze-hint").addEventListener("click", () => { inp.value = sent.missing; });
        studyBody.querySelector("#cloze-check").addEventListener("click", () => {
          if (inp.value.trim() === sent.missing) {
            statusMsg = "✅ Chính xác! Bạn đã thuộc câu này!";
            state.masteredSentences.add(sent.id); saveState(); speak(sent.ko, false);
          } else {
            statusMsg = "❌ Chưa đúng, thử lại nhé!";
          }
          draw();
        });
      }
    }
    draw();
  }

  function renderActiveTab() {
    if (state.activeTab === "ipa") renderIPATab();
    else if (state.activeTab === "vocab") renderVocabTab();
    else if (state.activeTab === "builder") renderBuilderTab();
    else if (state.activeTab === "practice") renderPracticeTab();
  }

  renderActiveTab();
})();
