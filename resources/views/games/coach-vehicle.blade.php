<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <meta name="robots" content="noindex, nofollow" />
  <title>The Coach Vehicle — JAGGAD Academy</title>

  <link rel="preconnect" href="https://api.fontshare.com" />
  <link href="https://api.fontshare.com/v2/css?f[]=synonym@400,500,600,700&display=swap" rel="stylesheet" />
  <link href="https://api.fontshare.com/v2/css?f[]=chillax@600,700&display=swap" rel="stylesheet" />


  @vite('resources/css/game.css')
</head>
<body class="cv-app">


  <header class="cv-nav">
    <div class="cv-nav__inner">
      <a class="cv-brand" href="/">
        <span class="cv-brand__name">JAGGAD Academy</span>
        <span class="cv-brand__sub">The Coach Vehicle · NLP Coaching Journey</span>
      </a>

      <nav class="cv-tabs" aria-label="Tampilan papan">
        <button id="btnTabBoard" type="button" class="cv-tab cv-tab--active">
          <svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14.106 5.553a2 2 0 0 0 1.788 0l3.659-1.83A1 1 0 0 1 21 4.619v12.764a1 1 0 0 1-.553.894l-4.553 2.277a2 2 0 0 1-1.788 0l-4.212-2.106a2 2 0 0 0-1.788 0l-3.659 1.83A1 1 0 0 1 3 19.381V6.618a1 1 0 0 1 .553-.894l4.553-2.277a2 2 0 0 1 1.788 0z"/><path d="M15 5.764v15"/><path d="M9 3.236v15"/></svg> Papan &amp; Kartu
        </button>
        <button id="btnTabTools" type="button" class="cv-tab">
          <svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M10 5H3"/><path d="M12 19H3"/><path d="M14 3v4"/><path d="M16 17v4"/><path d="M21 12h-9"/><path d="M21 19h-5"/><path d="M21 5h-7"/><path d="M8 10v4"/><path d="M8 12H3"/></svg> Alat &amp; Catatan
        </button>
        <button id="btnTabGuide" type="button" class="cv-tab">
          <svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 7v14"/><path d="M3 18a1 1 0 0 1-1-1V4a1 1 0 0 1 1-1h5a4 4 0 0 1 4 4 4 4 0 0 1 4-4h5a1 1 0 0 1 1 1v13a1 1 0 0 1-1 1h-6a3 3 0 0 0-3 3 3 3 0 0 0-3-3z"/></svg> Panduan
        </button>
      </nav>

      <div class="cv-nav__actions">
        <button id="btnOpenSetup" type="button" class="cv-btn cv-btn--quiet" title="Pengaturan sesi dan pemain">
          <svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 17H5"/><path d="M19 7h-9"/><circle cx="17" cy="17" r="3"/><circle cx="7" cy="7" r="3"/></svg> <span class="cv-btn__label">Setup Sesi</span>
        </button>
        <button id="btnToggleCoach" type="button" aria-pressed="true" class="cv-btn cv-btn--whisper">
          <svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M2.062 12.348a1 1 0 0 1 0-.696 10.75 10.75 0 0 1 19.876 0 1 1 0 0 1 0 .696 10.75 10.75 0 0 1-19.876 0"/><circle cx="12" cy="12" r="3"/></svg> <span class="cv-btn__label">Coach Whisper</span>
        </button>
        <button id="btnToggleSound" type="button" aria-label="Nyalakan atau matikan suara efek" aria-pressed="true" class="cv-iconbtn">
          <svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M11 4.702a.705.705 0 0 0-1.203-.498L6.413 7.587A1.4 1.4 0 0 1 5.416 8H3a1 1 0 0 0-1 1v6a1 1 0 0 0 1 1h2.416a1.4 1.4 0 0 1 .997.413l3.383 3.384A.705.705 0 0 0 11 19.298z"/><path d="M16 9a5 5 0 0 1 0 6"/><path d="M19.364 18.364a9 9 0 0 0 0-12.728"/></svg>
        </button>
      </div>
    </div>
  </header>

  <div class="cv-sessionbar">
    <div class="cv-sessionbar__inner">
      <div class="cv-sessionbar__controls">
        <label class="cv-inline-field">
          <span>Segmen</span>
          <select id="segmentSelect" class="cv-select">
            <option value="life">Life Coaching (Roda Hidup)</option>
            <option value="business" selected>Business Coaching (Proses Bisnis)</option>
            <option value="managerial">Managerial Coaching (Tim &amp; SDM)</option>
            <option value="executive">Executive Coaching (Directorship &amp; ROI)</option>
            <option value="psychological">Psychological Coaching (Emosi &amp; Diri)</option>
          </select>
        </label>

        <div class="cv-mode" role="group" aria-label="Mode sesi">
          <button id="modeBtnGuided" type="button" class="cv-seg cv-seg--active">1-on-1 Guided</button>
          <button id="modeBtnGroup" type="button" class="cv-seg">Group / Dadu</button>
        </div>
      </div>

      <div class="cv-sessionbar__right">
        <div id="turnIndicator" class="cv-turn">
          <span id="turnColorDot" class="cv-turn__dot" style="background:#2563eb"></span>
          <span>Giliran <strong id="turnPlayerName">Coachee 1</strong></span>
        </div>
        <button id="btnExportModal" type="button" class="cv-btn cv-btn--quiet">
          <svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M6 22a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h8a2.4 2.4 0 0 1 1.704.706l3.588 3.588A2.4 2.4 0 0 1 20 8v12a2 2 0 0 1-2 2z"/><path d="M14 2v5a1 1 0 0 0 1 1h5"/><path d="M10 9H8"/><path d="M16 13H8"/><path d="M16 17H8"/></svg> Ringkasan Sesi
        </button>
      </div>
    </div>
  </div>

  <main class="cv-main">

    <section id="viewBoard" class="cv-board-layout">

      <div class="cv-col">
        <div class="cv-playerbar">
          <div id="playersStrip" class="cv-players"></div>

          <div class="cv-playerbar__actions">
            <button id="btnPrevStep" type="button" aria-label="Mundur satu stasiun" title="Mundur 1 stasiun" class="cv-iconbtn">
              <svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m15 18-6-6 6-6"/></svg>
            </button>
            <button id="btnNextStep" type="button" class="cv-btn cv-btn--primary">
              <svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14"/><path d="m12 5 7 7-7 7"/></svg> <span id="btnNextLabel">Lanjut Stasiun</span>
            </button>
            <button id="btnRollDice" type="button" class="cv-btn cv-btn--primary hidden">
              <span id="diceIcon" class="cv-dice"><svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="12" height="12" x="2" y="10" rx="2" ry="2"/><path d="m17.92 14 3.5-3.5a2.24 2.24 0 0 0 0-3l-5-4.92a2.24 2.24 0 0 0-3 0L10 6"/><path d="M6 18h.01"/><path d="M10 14h.01"/><path d="M15 6h.01"/><path d="M18 9h.01"/></svg></span>
              <span id="diceLabel">Lempar Dadu (1–3)</span>
            </button>
            <button id="btnNextTurn" type="button" class="cv-btn cv-btn--quiet hidden">
              Giliran Berikut <svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 4v16"/><path d="M6.029 4.285A2 2 0 0 0 3 6v12a2 2 0 0 0 3.029 1.715l9.997-5.998a2 2 0 0 0 .003-3.432z"/></svg>
            </button>
            <button id="btnNewSession" type="button" class="cv-btn cv-btn--quiet hidden">
              <svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m18 14 4 4-4 4"/><path d="m18 2 4 4-4 4"/><path d="M2 18h1.973a4 4 0 0 0 3.3-1.7l5.454-8.6a4 4 0 0 1 3.3-1.7H22"/><path d="M2 6h1.972a4 4 0 0 1 3.6 2.2"/><path d="M22 18h-6.041a4 4 0 0 1-3.3-1.8l-.359-.45"/></svg>
              Sesi Baru
            </button>
          </div>
        </div>

        <div class="cv-legend" aria-label="Legenda zona papan">
          <span class="cv-legend__item cv-zone--start"><span class="cv-legend__dot"></span>1–3 · Start &amp; Contract</span>
          <span class="cv-legend__item cv-zone--departure"><span class="cv-legend__dot"></span>4–6 · Departure (WFO)</span>
          <span class="cv-legend__item cv-zone--vehicle"><span class="cv-legend__dot"></span>7–14 · Vehicle</span>
          <span class="cv-legend__item cv-zone--arrival"><span class="cv-legend__dot"></span>15–16 · Arrival</span>
        </div>

        <div class="cv-board-shell">
          <div id="boardGrid" class="cv-board"></div>
        </div>

        <section class="cv-panel" aria-labelledby="decksTitle">
          <div class="cv-panel__head">
            <h2 id="decksTitle" class="cv-panel__title">Dek kartu</h2>
            <p class="cv-hint">Klik dek untuk menarik kartu kapan saja.</p>
          </div>
          <div class="cv-decks">
            <button type="button" data-deck="segment" class="deck-btn cv-deck">
              <span class="cv-deck__label">Konteks</span>
              <span class="cv-deck__title">Kartu Segmen</span>
            </button>
            <button type="button" data-deck="case" class="deck-btn cv-deck">
              <span class="cv-deck__label">Simulasi & Dilema</span>
              <span class="cv-deck__title">Studi Kasus</span>
            </button>
            <button type="button" data-deck="clean" class="deck-btn cv-deck">
              <span class="cv-deck__label">David Grove</span>
              <span class="cv-deck__title">Clean Language</span>
            </button>
            <button type="button" data-deck="meta" class="deck-btn cv-deck">
              <span class="cv-deck__label">Bongkar filter</span>
              <span class="cv-deck__title">Meta Model</span>
            </button>
            <button type="button" data-deck="reframe" class="deck-btn cv-deck">
              <span class="cv-deck__label">Ubah persepsi</span>
              <span class="cv-deck__title">Reframing &amp; Provokatif</span>
            </button>
            <button type="button" data-deck="assignment" class="deck-btn cv-deck">
              <span class="cv-deck__label">Pasca sesi</span>
              <span class="cv-deck__title">Tugas Coaching</span>
            </button>
          </div>
        </section>
      </div>

      <div class="cv-col cv-col--side">
        <section id="activeCardPanel" class="cv-station">
          <header id="cardHeader" class="cv-station__head cv-zone--start">
            <span id="cardZoneBadge" class="cv-station__zone">ZONA 1 · START &amp; CONTRACT</span>
            <div class="cv-station__row">
              <h2 id="cardTitle" class="cv-station__title">1. Itinerary &amp; Ticket</h2>
            <button id="btnDrawStationCard" type="button" class="cv-btn cv-btn--onpanel">
                <svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m18 14 4 4-4 4"/><path d="m18 2 4 4-4 4"/><path d="M2 18h1.973a4 4 0 0 0 3.3-1.7l5.454-8.6a4 4 0 0 1 3.3-1.7H22"/><path d="M2 6h1.972a4 4 0 0 1 3.6 2.2"/><path d="M22 18h-6.041a4 4 0 0 1-3.3-1.8l-.359-.45"/></svg> Ganti Kartu
              </button>
            </div>
          </header>

          <div class="cv-station__body">
            <p id="cardSubtitle" class="cv-copy"></p>

            <div id="promptCardBox" class="cv-prompt">
              <div class="cv-prompt__top">
                <span id="promptDeckLabel" class="cv-prompt__label">KARTU STASIUN</span>
                <span id="promptCounter" class="cv-prompt__count">1 / 3</span>
              </div>
              <p id="promptQuestion" class="cv-prompt__q"></p>
              <p id="promptFollowup" class="cv-prompt__f"></p>
            </div>

            <div id="segmentLensBox" class="cv-lens">
              <p class="cv-lens__head">
                <svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="m16.24 7.76-1.804 5.411a2 2 0 0 1-1.265 1.265L7.76 16.24l1.804-5.411a2 2 0 0 1 1.265-1.265z"/></svg> Lensa segmen aktif · <span id="segmentLensName">Business Coaching</span>
              </p>
              <p id="segmentLensText" class="cv-lens__text"></p>
            </div>

            <div id="coachWhisperBox" class="cv-whisper">
              <div class="cv-whisper__top">
                <span class="cv-whisper__label"><svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 13c0 5-3.5 7.5-7.66 8.95a1 1 0 0 1-.67-.01C7.5 20.5 4 18 4 13V6a1 1 0 0 1 1-1c2 0 4.5-1.2 6.24-2.72a1.17 1.17 0 0 1 1.52 0C14.51 3.81 17 5 19 5a1 1 0 0 1 1 1z"/><path d="m9 12 2 2 4-4"/></svg> Coach Whisper · khusus fasilitator</span>
                <span id="coachTechTag" class="cv-whisper__tag">Contract &amp; Rapport</span>
              </div>
              <p id="coachWhisperText" class="cv-whisper__text"></p>
            </div>

            <div class="cv-note">
              <label for="quickNoteInput" class="cv-label">Catat insight atau jawaban Coachee di stasiun ini</label>
              <div class="cv-note__row">
                <textarea id="quickNoteInput" rows="2" class="cv-textarea" placeholder="Kata kunci, metafora, atau komitmen…"></textarea>
                <button id="btnSaveNote" type="button" class="cv-btn cv-btn--primary">Simpan</button>
              </div>
            </div>
          </div>
        </section>

        <section class="cv-panel cv-scale">
          <div class="cv-panel__head">
            <h2 class="cv-panel__title">Progress Scale <span class="cv-muted">0–10</span></h2>
            <span id="scaleDeltaBadge" class="cv-delta cv-delta--flat">Delta +0</span>
          </div>
          <p class="cv-scale__who">Pemain aktif · <strong id="scalePlayerLabel">Coachee 1</strong></p>

          <div class="cv-scale__grid">
            <div class="cv-scale__cell">
              <label for="scaleStartInput">Awal sesi</label>
              <input id="scaleStartInput" type="number" min="0" max="10" value="4" class="cv-scale__input" />
            </div>
            <div class="cv-scale__cell cv-scale__cell--current">
              <span class="cv-scale__cell-label">Saat ini</span>
              <span id="scaleCurrentVal" class="cv-scale__value">4</span>
            </div>
            <div class="cv-scale__cell">
              <label for="scaleTargetInput">Target sesi</label>
              <input id="scaleTargetInput" type="number" min="0" max="10" value="8" class="cv-scale__input" />
            </div>
          </div>

          <input id="scaleCurrentSlider" type="range" min="0" max="10" value="4" class="cv-range" aria-label="Skala progres saat ini" />
          <div class="cv-scale__legend">
            <span>0 · Dalam masalah</span>
            <span>5 · Transisi</span>
            <span>10 · Desired state</span>
          </div>
        </section>
      </div>
    </section>

    <section id="viewTools" class="cv-tools hidden">

      <div class="cv-col">
        <section class="cv-panel">
          <div class="cv-panel__head">
            <div>
              <h2 class="cv-panel__title">Change Equation</h2>
              <p class="cv-hint">Gleicher, Beckhard &amp; Harris · perubahan terjadi bila <strong>D × V × F &gt; R</strong>.</p>
            </div>
            <span id="changeStatusBadge" class="cv-badge cv-badge--ok">Siap berubah</span>
          </div>

          <div class="cv-eq">
            <div class="cv-eq__row">
              <div class="cv-eq__label">
                <span>D · Dissatisfaction</span>
                <span id="valD" class="cv-eq__value">7</span>
              </div>
              <input id="sliderD" type="range" min="1" max="10" value="7" class="cv-range" aria-label="D, ketidakpuasan saat ini" />
            </div>
            <div class="cv-eq__row">
              <div class="cv-eq__label">
                <span>V · Vision</span>
                <span id="valV" class="cv-eq__value">7</span>
              </div>
              <input id="sliderV" type="range" min="1" max="10" value="7" class="cv-range" aria-label="V, visi yang menginspirasi" />
            </div>
            <div class="cv-eq__row">
              <div class="cv-eq__label">
                <span>F · First Steps</span>
                <span id="valF" class="cv-eq__value">6</span>
              </div>
              <input id="sliderF" type="range" min="1" max="10" value="6" class="cv-range" aria-label="F, langkah awal yang mudah" />
            </div>
            <div class="cv-eq__row">
              <div class="cv-eq__label">
                <span>R · Resistance <span class="cv-muted">(× 30)</span></span>
                <span id="valR" class="cv-eq__value">5 (Skor: 150)</span>
              </div>
              <input id="sliderR" type="range" min="1" max="10" value="5" class="cv-range cv-range--resist" aria-label="R, daya tolak berubah" />
            </div>
          </div>

          <div class="cv-eq__scores">
            <p>Daya dorong <strong id="scoreDVF">294</strong></p>
            <p>Daya tolak <strong id="scoreR">150</strong></p>
          </div>
        </section>

        <section class="cv-panel">
          <h2 class="cv-panel__title">Peta respon cepat PRO Model</h2>
          <p class="cv-hint">Manual NCA hlm. 25–26 · alihkan Problem/Remedy menuju Outcome.</p>
          <dl class="cv-pro">
            <div class="cv-pro__row">
              <dt>P · Problem</dt>
              <dd>“Dan, [ulang kalimat problem], dan hasil akhir apa yang Anda inginkan terjadi?”</dd>
            </div>
            <div class="cv-pro__row">
              <dt>R · Remedy</dt>
              <dd>“Dan, saat [hal yang ingin dikurangi] berkurang, lalu apa yang terjadi?”</dd>
            </div>
            <div class="cv-pro__row">
              <dt>O · Outcome</dt>
              <dd>“Dan, Anda ingin [outcome], kira-kira seperti apakah [outcome] itu?”</dd>
            </div>
            <div class="cv-pro__row">
              <dt>Res · Resources</dt>
              <dd>“Dan, [sumber daya Anda], di manakah sumber daya itu bekerja?”</dd>
            </div>
          </dl>
        </section>
      </div>

      <div class="cv-col">
        <section class="cv-panel">
          <div class="cv-panel__head">
            <h2 class="cv-panel__title">Action Plan &amp; Reframing Belief</h2>
            <p class="cv-hint">Form 5 &amp; 11 · tersimpan per pemain.</p>
          </div>

          <div class="cv-form">
            <div class="cv-form__row">
              <label class="cv-field">
                <span class="cv-label">Limiting belief</span>
                <input id="inputLimiting" type="text" class="cv-input" placeholder="Tim saya tidak bisa mandiri…" />
              </label>
              <label class="cv-field">
                <span class="cv-label">Empowering belief</span>
                <input id="inputEmpowering" type="text" class="cv-input" placeholder="Tim tumbuh saat diberi kepercayaan…" />
              </label>
            </div>

            <label class="cv-field">
              <span class="cv-label">Well-formed outcome</span>
              <input id="inputOutcome" type="text" class="cv-input" placeholder="Positif, kini, VAKOG, dalam kendali sendiri…" />
            </label>

            <label class="cv-field">
              <span class="cv-label">Langkah awal SMART &amp; target waktu</span>
              <textarea id="inputActionPlan" rows="2" class="cv-textarea" placeholder="1–3 langkah pertama dalam 7 hari ke depan…"></textarea>
            </label>

            <label class="cv-field">
              <span class="cv-label">Perayaan kesuksesan</span>
              <input id="inputCelebration" type="text" class="cv-input" placeholder="Bagaimana Coachee merayakan saat target tercapai?" />
            </label>
          </div>
        </section>

        <section class="cv-panel">
          <div class="cv-panel__head">
            <h2 class="cv-panel__title">Log insight</h2>
            <button id="btnClearLog" type="button" class="cv-linkbtn">Bersihkan log</button>
          </div>
          <div id="sessionLogList" class="cv-log">
            <p class="cv-log__empty">Belum ada catatan. Simpan insight dari panel kartu di tab Papan &amp; Kartu.</p>
          </div>
        </section>
      </div>
    </section>

    <section id="viewGuide" class="cv-guide hidden">
      <div class="cv-guide__head">
        <h2 class="cv-guide__title">Cara memainkan The Coach Vehicle</h2>
        <p class="cv-copy">Panduan cepat fasilitator untuk menjalankan sesi NLP coaching dengan papan 16 stasiun.</p>
      </div>

      <div class="cv-guide__modes">
        <article class="cv-mode-block">
          <h3>Mode 1 · 1-on-1 Guided</h3>
          <p class="cv-hint">Rekomendasi untuk Executive &amp; Life Coaching.</p>
          <ul>
            <li>Pilih satu Coachee dan segmen coaching yang sesuai.</li>
            <li>Jalankan <strong>Lanjut Stasiun</strong> berurutan dari petak 1 sampai 16, atau klik stasiun yang relevan.</li>
            <li>Nyalakan <strong>Coach Whisper</strong> di layar fasilitator untuk panduan PRO Model.</li>
            <li>Catat insight di setiap stasiun, lalu tutup di petak 16 dengan <strong>Ringkasan Sesi</strong>.</li>
          </ul>
        </article>
        <article class="cv-mode-block">
          <h3>Mode 2 · Group / Dadu</h3>
          <p class="cv-hint">2–6 peserta, ideal 45–90 menit per putaran.</p>
          <ul>
            <li>Buka <strong>Setup Sesi</strong>, isi 2–6 nama, lalu pindah ke mode Group / Dadu.</li>
            <li>Tiap giliran peserta melempar dadu 1–3 langkah dan menjawab kartu 2–3 menit.</li>
            <li>Peserta lain berperan sebagai Peer Observer dan boleh menarik kartu Clean Language atau Reframing.</li>
            <li>Setiap peserta menyimpan Action Plan-nya sendiri di tab Alat &amp; Catatan.</li>
          </ul>
        </article>
      </div>

      <div class="cv-guide__zones">
        <h3>Empat zona papan</h3>
        <div class="cv-zone-row cv-zone--start">
          <span class="cv-zone-row__dot"></span>
          <p><strong>Start &amp; Contract · petak 1–3</strong> Kontrak, ranking masalah, dan Pre-Session Change.</p>
        </div>
        <div class="cv-zone-row cv-zone--departure">
          <span class="cv-zone-row__dot"></span>
          <p><strong>Departure / WFO · petak 4–6</strong> Well-Formed Outcome, metafora, dan skala awal.</p>
        </div>
        <div class="cv-zone-row cv-zone--vehicle">
          <span class="cv-zone-row__dot"></span>
          <p><strong>Vehicle · petak 7–14</strong> Resources, Coping, Exception, Value, Reframing, Process, Perceptual Position, Wild Card.</p>
        </div>
        <div class="cv-zone-row cv-zone--arrival">
          <span class="cv-zone-row__dot"></span>
          <p><strong>Arrival / Action · petak 15–16</strong> Action Plan SMART, tugas coaching, dan perayaan progres.</p>
        </div>
      </div>
    </section>
  </main>

  <div id="setupModal" class="cv-modal hidden" role="dialog" aria-modal="true" aria-labelledby="setupTitle">
    <div class="cv-modal__card">
      <div class="cv-modal__head">
        <h2 id="setupTitle" class="cv-modal__title">Pengaturan sesi &amp; pemain</h2>
        <button id="btnCloseSetup" type="button" class="cv-iconbtn" aria-label="Tutup pengaturan"><svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M18 6 6 18"/><path d="m6 6 12 12"/></svg></button>
      </div>

      <div class="cv-modal__body">
        <label class="cv-field">
          <span class="cv-label">Jumlah peserta</span>
          <select id="playerCountSelect" class="cv-select">
            <option value="1">1 Coachee (sesi 1-on-1)</option>
            <option value="2">2 peserta (berpasangan)</option>
            <option value="3">3 peserta (coach–coachee–observer)</option>
            <option value="4">4 peserta (group coaching)</option>
            <option value="5">5 peserta (group coaching)</option>
            <option value="6">6 peserta (workshop meja)</option>
          </select>
        </label>

        <div id="playerNamesContainer" class="cv-setup-rows"></div>
      </div>

      <div class="cv-modal__foot">
        <button id="btnResetGame" type="button" class="cv-btn cv-btn--danger">Reset papan</button>
        <button id="btnApplySetup" type="button" class="cv-btn cv-btn--primary">Terapkan &amp; mulai</button>
      </div>
    </div>
  </div>

  <div id="exportModal" class="cv-modal hidden" role="dialog" aria-modal="true" aria-labelledby="exportTitle">
    <div class="cv-modal__card">
      <div class="cv-modal__head">
        <h2 id="exportTitle" class="cv-modal__title">Ringkasan sesi &amp; action plan</h2>
        <button id="btnCloseExport" type="button" class="cv-iconbtn" aria-label="Tutup ringkasan"><svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M18 6 6 18"/><path d="m6 6 12 12"/></svg></button>
      </div>

      <div class="cv-modal__body">
        <textarea id="exportTextArea" readonly rows="12" class="cv-export" aria-label="Teks ringkasan sesi"></textarea>
      </div>

      <div class="cv-modal__foot cv-modal__foot--end">
        <button id="btnCopySummary" type="button" class="cv-btn cv-btn--primary">
          <svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="14" height="14" x="8" y="8" rx="2" ry="2"/><path d="M4 16c-1.1 0-2-.9-2-2V4c0-1.1.9-2 2-2h10c1.1 0 2 .9 2 2"/></svg> Salin teks ringkasan
        </button>
      </div>
    </div>
  </div>

  <div id="diceOverlay" class="cv-dice-overlay hidden" aria-hidden="true">
    <div class="cv-dice-stage">
      <div id="diceCube" class="cv-die" data-face="1">
        <span class="cv-die__pip" style="grid-row:2;grid-column:2"></span>
      </div>
      <p id="diceResult" class="cv-dice-result"></p>
    </div>
  </div>

  <div id="toast" role="status" aria-live="polite" class="cv-toast hidden"></div>
  <script>
    // ==================== DATA MODEL (GROUNDED IN NCA MANUAL & FORM PDF) ====================
    const PLAYER_COLORS = ['#2563eb', '#10b981', '#f59e0b', '#e11d48', '#8b5cf6', '#06b6d4'];

    const SEGMENTS = {
      life: {
        name: 'Life Coaching',
        lens: 'Fokus pada keseimbangan Fisik (Jismani), Psikis (Nafsani), dan Spiritual (Ruhani) menggunakan 8 area Roda Hidup (Wheel of Life): Cinta, Rekreasi, Karir, Sahabat/Keluarga, Perkembangan Pribadi/Spiritual, Kekayaan/Uang, Kebugaran/Kesehatan, Kreativitas/Ekspresi.',
        cards: [
          { q: 'Dari 8 area Roda Hidup (Cinta, Rekreasi, Karir, Keluarga, Spiritual, Keuangan, Kesehatan, Kreativitas), area mana yang skornya paling rendah dan berdampak besar ke area lain?', f: 'Minta Coachee memberi skor 1–10 untuk 3 area terpenting saat ini.' },
          { q: 'Bila hidup Anda diibaratkan sebuah kendaraan menuju makna hidup yang lebih utuh, bagian mana yang sedang perlu diservis pertama kali?', f: 'Gali keseimbangan antara fisik, psikis, dan spiritual.' },
          { q: 'Jika Anda melihat diri Anda 1 tahun dari sekarang hidup lebih seimbang dan penuh makna, kebiasaan harian apa yang paling jelas berubah?', f: 'Gunakan pertanyaan VAKOG: apa yang dilihat, didengar, dan dirasakan.' }
        ]
      },
      business: {
        name: 'Business Coaching',
        lens: 'Fokus pada 5 pilar proses bisnis (Manual NCA hlm. 43): Customer, Marketing, Financial & Accounting, Proses Bisnis, dan Sumber Daya Manusia.',
        cards: [
          { q: '[BOTTLENECK 5 PILAR] Di antara 5 pilar bisnis (Customer, Marketing, Financial & Accounting, Proses Bisnis, SDM), pilar mana yang saat ini menjadi sumbatan terbesar pertumbuhan omzet atau profit Anda?', f: 'Lokalisir masalah menjadi angka/fakta spesifik dengan Meta Model (Seberapa banyak? Sejak kapan?).' },
          { q: '[CUSTOMER] Apa alasan paling nyata pelanggan terbaik Anda memilih bertahan dan merekomendasikan bisnis Anda—dan bagaimana cara melipatgandakan pengalaman itu?', f: 'Gali bukti indrawi (VAKOG) dari umpan balik pelanggan nyata.' },
          { q: '[CUSTOMER] Di titik mana pelanggan paling sering kecewa atau berhenti membeli ulang, dan perbaikan proses apa yang 100% berada dalam kendali Anda minggu ini?', f: 'Ubah keluhan soal pasar menjadi Well-Formed Outcome internal.' },
          { q: '[MARKETING] Saluran pemasaran mana yang selama ini menyedot biaya/energi paling besar tapi konversinya paling tipis—dan eksperimen baru apa yang layak diuji 14 hari ke depan?', f: 'Gunakan paradigma Coping Exploration: hentikan yang tidak efektif.' },
          { q: '[MARKETING] Jika calon pelanggan ideal mendengar pesan promosi Anda dalam 10 detik, nilai pembeda apa yang langsung membuat mereka yakin untuk menghubungi Anda?', f: 'Uji kejelasan positioning dengan pertanyaan Clean Language.' },
          { q: '[FINANCIAL & ACCOUNTING] Angka keuangan mana (margin, arus kas, piutang, atau kebocoran biaya) yang paling sering Anda hindari untuk dilihat, dan apa yang terjadi bila Anda memantaunya rutin tiap pekan?', f: 'Ubah kecemasan finansial menjadi ukuran objektif & target 90 hari.' },
          { q: '[FINANCIAL & ACCOUNTING] Jika Anda harus menaikkan profit bersih 15% tanpa menambah modal baru, pos pemborosan atau strategi harga mana yang paling cepat memberi dampak?', f: 'Chunk down menjadi 1 keputusan finansial paling mudah hari ini.' },
          { q: '[PROSES BISNIS] Pekerjaan operasional apa yang masih sangat bergantung pada kehadiran Anda pribadi, dan SOP sederhana apa yang bisa membuatnya berjalan otomatis?', f: 'Tentukan 1 alur kerja yang siap didelegasikan minggu ini.' },
          { q: '[PROSES BISNIS] Di mata pelanggan dan tim internal, tahap proses bisnis mana yang paling lambat atau sering memicu kesalahan berulang?', f: 'Gunakan Perceptual Position: lihat proses dari kacamata staf lapangan & pelanggan.' },
          { q: '[SDM BISNIS] Orang kunci (key person) seperti apa yang paling dibutuhkan bisnis Anda untuk naik kelas tahun ini, dan apa yang perlu Anda siapkan agar talenta terbaik betah bertumbuh bersama Anda?', f: 'Tinjau kembali sistem kompensasi, budaya, dan kejelasan peran.' }
        ]
      },
      managerial: {
        name: 'Managerial Coaching',
        lens: 'Fokus pada 8 tugas manajerial (Manual NCA hlm. 45): Recruitment, Selection, Placement, Remuneration, Disciplining, Performance Management, Org Development, Training & Development + Gaya Kepemimpinan Situasional (Inventori 1 & Form 14–17).',
        cards: [
          { q: '[KEPEMIMPINAN SITUASIONAL] Melihat tingkat kematangan tim Anda saat ini (Form 16), anggota tim mana yang sedang butuh gaya Telling, Selling (Coaching), Participating, atau Delegating?', f: 'Cek apakah gaya dominan Anda justru menghambat kemandirian staf senior atau membiarkan staf baru kebingungan.' },
          { q: '[RECRUITMENT & SELECTION] Kesalahan pola rekrutmen atau seleksi apa yang pernah berulang di tim Anda, dan kriteria perilaku konkret apa yang wajib diuji pada kandidat berikutnya?', f: 'Pisahkan asumsi kesan pertama dari indikator kompetensi terukur.' },
          { q: '[PLACEMENT] Adakah anggota tim yang kinerjanya rendah bukan karena malas, melainkan salah penempatan peran? Bagaimana memetakan kekuatan utamanya ke posisi yang lebih tepat?', f: 'Gunakan Form 16 (Analisa Kematangan Bawahan) & Resources Exploration.' },
          { q: '[REMUNERATION & MOTIVASI] Selain gaji, bentuk pengakuan atau insentif non-finansial apa yang paling menggerakkan motivasi intrinsik masing-masing anggota tim Anda?', f: 'Amati Meta Program tim: siapa yang Moving Toward (target/bonus) vs Moving Away (aman/jelas)?' },
          { q: '[DISCIPLINING] Saat menghadapi pelanggaran disiplin atau keterlambatan target berulang, bagaimana cara Anda menegur secara tegas tanpa merusak rapport dan harga diri karyawan?', f: 'Latih kalimat pembuka Accept–Utilize lalu fokus pada perilaku & akibatnya (Form 6).' },
          { q: '[PERFORMANCE MANAGEMENT] Indikator kinerja (KPI) apa di tim Anda yang masih kabur sehingga sering memicu salah paham saat evaluasi, dan bagaimana merumuskannya secara spesifik?', f: 'Terapkan 7 syarat Form 5 agar target dipahami sama oleh atasan dan bawahan.' },
          { q: '[PROBLEM KARYAWAN — FORM 17] Untuk satu bawahan yang sedang bermasalah, apakah akarnya ada di area Perusahaan (Peraturan/Performance) atau Di Luar Pekerjaan (Fisik/Keuangan/Psikis)?', f: 'Tentukan peran tepat Anda: apakah perlu Instruktur, Coach, Counselor, atau Mentor (Form 14)?' },
          { q: '[TRAINING & DEVELOPMENT] Keterampilan paling krusial apa yang bila dikuasai tim Anda dalam 60 hari ke depan akan langsung memangkas beban koreksi kerja Anda hingga separuh?', f: 'Susun rencana pendampingan mikro mingguan, bukan sekadar pelatihan satu kali.' },
          { q: '[ORGANIZATIONAL DEVELOPMENT] Kebiasaan rapat, koordinasi lintas divisi, atau alur delegasi apa yang paling sering memicu gesekan—dan aturan main baru apa yang bisa disepakati bersama tim?', f: 'Gunakan Perceptual Position dari sudut pandang divisi lain.' },
          { q: '[KESIAPAN PROMOSI — FORM 15] Jika besok Anda dipromosikan naik satu tingkat, siapa kandidat pengganti Anda saat ini dan 2 tugas kunci apa yang bisa mulai Anda delegasikan bulan ini?', f: 'Gunakan Form 15 untuk memetakan celah kematangan diri & kaderisasi.' }
        ]
      },
      executive: {
        name: 'Executive Coaching',
        lens: 'Fokus pada fungsi Directorship (Manual NCA hlm. 44): ROI, Director Team, Customer–Product–Process–Marketing Driven, Strategic, dan Organizational Cultures.',
        cards: [
          { q: 'Sebagai pemimpin strategis, keputusan kunci apa di level Director Team atau budaya organisasi yang akan memberikan lonjakan ROI tertinggi tahun ini?', f: 'Gunakan Perceptual Position: lihat dari sudut pandang Board, Karyawan, dan Pasar.' },
          { q: 'Seberapa selaras strategi perusahaan Anda saat ini antara poros Customer, Product, Process, dan Marketing Driven?', f: 'Identifikasi satu celah penyelarasan (gap) yang paling mendesak.' },
          { q: 'Budaya organisasi (Organizational Culture) seperti apa yang ingin Anda wariskan, dan perilaku pribadi apa di level puncak yang perlu menjadi teladan pertamanya?', f: 'Eksplorasi level Identitas & Keyakinan (Neurological Levels).' }
        ]
      },
      psychological: {
        name: 'Psychological Coaching',
        lens: 'Fokus pada fasilitasi tujuan diri (Manual NCA hlm. 42): Pengelolaan Emosi, Pasangan, Pertumbuhan & Pengembangan Diri, Penguatan Diri, serta kewaspadaan terhadap Stress & Burnout (Inventori 2 & 3).',
        cards: [
          { q: 'Emosi apa yang paling sering mengganggu akhir-akhir ini, dan di bagian tubuh mana sensasi itu biasanya paling terasa?', f: 'Eksplorasi secara simbolik (David Grove) dan ubah submodalitasnya.' },
          { q: 'Jika kelelahan emosional (burnout) atau tekanan hidup saat ini berada di skala 0–10, di angka berapa Anda sekarang dan hal kecil apa yang bisa menurunkannya 1 poin?', f: 'Catat: bila terindikasi krisis berat/trauma, sigap alihkan ke sesi konseling/terapi profesional.' },
          { q: 'Kualitas diri apa yang dulu pernah membantu Anda bangkit dari masa sulit, yang bisa Anda aktifkan kembali hari ini?', f: 'Jangkar (anchor) sumber daya internal Coachee.' }
        ]
      }
    };

    const TILES = [
      {
        id: 1, zone: 'START', zoneLabel: 'ZONA 1 • START & CONTRACT', color: 'amber',
        title: 'Itinerary & Ticket',
        subtitle: 'Menyepakati kontrak coaching, kerahasiaan, peran Coach–Coachee, dan kesiapan belajar (Form 1 & 4).',
        tech: 'Contract & Rapport',
        whisper: 'Bangun rapport dulu (Mirroring & Matching nafas, tempo suara, postur). Pastikan Coachee tepat difasilitasi dengan Coaching (bukan terapi/instruksi).',
        cards: [
          { q: 'Apa yang membawa Anda datang ke sesi perjalanan coaching hari ini, dan apa harapan terbesar Anda setelah sesi ini selesai?', f: 'Sepakati durasi, kerahasiaan, dan tujuan sesi.' },
          { q: 'Jika sesi hari ini adalah sebuah perjalanan, kelas perjalanan dan kecepatan seperti apa yang paling nyaman untuk Anda?', f: 'Amati gaya motivasi (Pro-Active vs Reactive, Procedural vs Optional).' },
          { q: 'Apa tanda paling jelas bahwa waktu kita hari ini benar-benar bernilai dan berhasil bagi Anda?', f: 'Tulis kriteria sukses sesi pada catatan.' }
        ]
      },
      {
        id: 2, zone: 'START', zoneLabel: 'ZONA 1 • START & CONTRACT', color: 'amber',
        title: 'Rank the Problem',
        subtitle: 'Melokalisir keluhan dan mengurutkan prioritas masalah agar sesi tetap tajam dan fokus (Form 8).',
        tech: 'Problem Mapping',
        whisper: 'Jangan biarkan sesi melebar ke banyak topik. Minta Coachee menyebut 3–5 keluhan, lalu pilih Ranking #1 yang paling berdampak.',
        cards: [
          { q: 'Apa saja keluhan atau tantangan yang sedang memenuhi pikiran Anda saat ini? Dari semuanya, mana Ranking #1 yang paling penting diselesaikan duluan?', f: 'Lokalisir: sejak kapan, di mana, dan dengan siapa masalah itu muncul?' },
          { q: 'Bagaimana persisnya urutan kejadian saat masalah Ranking #1 itu biasanya muncul?', f: 'Pahami struktur perilaku (NLP: setiap perilaku memiliki struktur).' },
          { q: 'Apa dampak terbesar jika tantangan Ranking #1 ini berhasil Anda tuntaskan bulan ini?', f: 'Mulai geser perhatian dari Problem ke arah Outcome.' }
        ]
      },
      {
        id: 3, zone: 'START', zoneLabel: 'ZONA 1 • START & CONTRACT', color: 'amber',
        title: 'Pre-Session Change',
        subtitle: 'Menggali perubahan positif yang sudah mulai terjadi sebelum sesi + konversi PRO Model.',
        tech: 'PRO Model',
        whisper: 'Dengarkan kalimat Coachee: apakah Problem, Remedy, Outcome, atau Resources? Segera alihkan Problem/Remedy ke Outcome ("Hasil akhir apa yang Anda inginkan?").',
        cards: [
          { q: 'Sebelum kita bertemu hari ini, perubahan kecil atau langkah positif apa saja menuju solusi yang sebenarnya sudah mulai terjadi?', f: 'Apresiasi inisiatif awal Coachee untuk membangun kepercayaan diri.' },
          { q: 'Jika keluhan Anda tadi diubah dari "apa yang tidak diinginkan" menjadi "apa yang benar-benar diinginkan", bagaimana kalimat positifnya?', f: 'Latih konversi Problem/Remedy menjadi kalimat Outcome.' },
          { q: 'Bagian mana dari situasi Anda saat ini yang sebenarnya sudah berjalan cukup baik dan ingin tetap dipertahankan?', f: 'Pisahkan area bermasalah dari sumber daya yang sudah stabil.' }
        ]
      },
      {
        id: 4, zone: 'DEPARTURE', zoneLabel: 'ZONA 2 • DEPARTURE (WFO)', color: 'emerald',
        title: 'Destination (WFO)',
        subtitle: 'Merumuskan Well-Formed Outcome (6 syarat) memakai Miracle, Videotape, atau Crystal Ball Question.',
        tech: 'Well-Formed Outcome',
        whisper: 'Cek 6 syarat WFO: (1) Positif, (2) Kini, (3) Panca Indrawi/VAKOG, (4) Konteks jelas, (5) Kendali sendiri, (6) Memanfaatkan sumber daya.',
        cards: [
          { q: 'MIRACLE QUESTION: Bila malam ini terjadi keajaiban sehingga tujuan Anda tercapai, saat bangun pagi besok apa persisnya yang Anda lihat, dengar, dan rasakan berbeda?', f: 'Siapa orang pertama yang menyadari perubahan pada diri Anda?' },
          { q: 'VIDEOTAPE QUESTION: Bayangkan Anda memutar video saat tujuan Anda tercapai. Adegan apa yang tampil di layar? Apa yang sedang Anda lakukan dan ucapkan?', f: 'Gali detail spesifik perilaku dan konteks waktu/tempat.' },
          { q: 'CRYSTAL BALL QUESTION: Saat melihat bola kristal masa depan di mana Anda sudah menemukan solusi, perubahan nyata apa yang paling menonjol pada diri Anda?', f: 'Pastikan tujuan tersebut 100% dalam kendali diri Coachee.' }
        ]
      },
      {
        id: 5, zone: 'DEPARTURE', zoneLabel: 'ZONA 2 • DEPARTURE (WFO)', color: 'emerald',
        title: 'Metaphor & Symbolic',
        subtitle: 'Menjelajahi lanskap mental Coachee melalui metafora atau sensasi simbolik tubuh (David Grove).',
        tech: 'Clean Language',
        whisper: 'Gunakan kata persis dari Coachee tanpa mengotori dengan interpretasi Coach. Pakai pola: "Dan [X], kira-kira seperti apakah [X] itu?"',
        cards: [
          { q: 'METAPHOR OF OUTCOME: Jika kondisi ideal yang Anda inginkan diibaratkan sesuatu (benda, alam, atau perjalanan), itu laksana/seperti apa?', f: 'Lanjutkan: "Dan adakah hal lainnya tentang [metafora itu]?"' },
          { q: 'SYMBOLIC OF OUTCOME: Saat memikirkan tantangan dan tujuan Anda, di bagian tubuh mana sensasinya terasa? Ingin berubah menjadi rasa seperti apa?', f: 'Contoh: "ikatan ketat di dada mengendur dan terasa hangat lega".' },
          { q: 'EKSPLORASI VAKOG: Jika tujuan Anda memiliki bentuk, warna, suara, dan gerak—seperti apa wujudnya saat ini?', f: 'Amati Eye Accessing Cues saat Coachee mengakses gambaran mentalnya.' }
        ]
      },
      {
        id: 6, zone: 'DEPARTURE', zoneLabel: 'ZONA 2 • DEPARTURE (WFO)', color: 'emerald',
        title: 'Baseline Scaling',
        subtitle: 'Menetapkan titik keberangkatan pada Skala 0–10 dan mengecek kesiapan berubah (D×V×F > R).',
        tech: 'Scaling & Change Eq.',
        whisper: 'Minta Coachee mengisi slider Progress Scale (0–10) di panel kanan! Cek juga Change Equation di tab Alat jika resistensi terasa tinggi.',
        cards: [
          { q: 'Dalam skala 0–10 (0 = tenggelam di masalah, 10 = tujuan tercapai penuh), di angka berapa Anda sekarang? Dan di akhir sesi ini ingin naik ke angka berapa?', f: 'Masukkan angkanya di panel Progress Scale di sebelah kanan.' },
          { q: 'Mengapa Anda berada di angka tersebut sekarang, bukan di angka 0? Apa yang sudah berhasil membuat Anda bertahan sampai di titik ini?', f: 'Pertanyaan ini langsung memunculkan kesadaran sumber daya.' },
          { q: 'Dalam skala 0–10, seberapa yakin Anda saat ini bahwa tujuan ini bisa dicapai? Apa yang membuat keyakinan itu naik +1 poin?', f: 'Identifikasi faktor pengungkit keyakinan (self-efficacy).' }
        ]
      },
      {
        id: 7, zone: 'VEHICLE', zoneLabel: 'ZONA 3 • VEHICLE (1/8)', color: 'indigo',
        title: 'Resources Exploration',
        subtitle: 'Menggali seluruh aset, keterampilan, prestasi, hobi, dan pengalaman hidup Coachee (Manual NCA hlm. 35).',
        tech: 'Paradigma: Semua Sumber Daya Ada',
        whisper: 'Ingat paradigma NLP: seluruh sumber daya yang diperlukan untuk berubah sudah ada pada diri Coachee. Gali kisah prestatif atau hobi yang bisa ditransfer.',
        cards: [
          { q: 'Pengalaman sulit atau krisis besar apa di masa lalu yang berhasil Anda lewati, dan kekuatan diri apa yang Anda gunakan saat itu?', f: 'Bagaimana kekuatan itu bisa dipakai untuk tujuan Anda sekarang?' },
          { q: 'Keterampilan, hobi, atau prestasi apa yang paling Anda banggakan dan sering diakui orang lain dari diri Anda?', f: 'Hubungkan kualitas dari hobi/profesi ke tantangan saat ini.' },
          { q: 'Siapa orang-orang di sekitar Anda (mentor, tim, keluarga, jaringan) yang memberi pengaruh positif dan bisa menjadi sumber dukungan?', f: 'Catat siapa yang bisa diajak berkolaborasi.' }
        ]
      },
      {
        id: 8, zone: 'VEHICLE', zoneLabel: 'ZONA 3 • VEHICLE (2/8)', color: 'indigo',
        title: 'Coping Exploration',
        subtitle: 'Mengevaluasi langkah yang sudah pernah dilakukan: mana yang berhasil dan mana yang perlu dihentikan.',
        tech: 'Feedback vs Failure',
        whisper: 'Gunakan paradigma NLP "Tidak ada kegagalan, yang ada hanyalah umpan balik". Bantu Coachee melepas pola lama yang tidak efektif tanpa merasa disalahkan.',
        cards: [
          { q: 'Upaya apa saja yang sudah Anda lakukan selama ini untuk mengatasi masalah atau mengejar tujuan tersebut, dan bagaimana hasilnya?', f: 'Pisahkan mana yang memberi hasil positif dan mana yang menguras energi.' },
          { q: 'Dari berbagai usaha yang sudah dicoba, kebiasaan atau cara mana yang ternyata tidak efektif dan perlu segera Anda hentikan?', f: 'Menghentikan yang salah sering kali mempercepat solusi.' },
          { q: 'Pelajaran berharga (umpan balik) apa yang Anda dapatkan dari upaya-upaya sebelumnya yang belum membuahkan hasil maksimal?', f: 'Ubah rasa gagal menjadi data strategis.' }
        ]
      },
      {
        id: 9, zone: 'VEHICLE', zoneLabel: 'ZONA 3 • VEHICLE (3/8)', color: 'indigo',
        title: 'Strategy (Exception)',
        subtitle: 'Menemukan momen pengecualian (Exception) ketika masalah tidak muncul atau solusi pernah berhasil.',
        tech: 'Exception Finding',
        whisper: 'Saat Coachee bilang "selalu gagal" atau "tidak pernah bisa", bongkar generalisasi dengan mencari 1 momen pengecualian sekecil apa pun.',
        cards: [
          { q: 'Biarkan ingatan Anda mengembara ke masa lalu: adakah satu momen atau satu hari di mana Anda bebas dari masalah ini atau berhasil mengatasinya?', f: 'Apa persisnya yang Anda lakukan, pikirkan, dan rasakan saat itu?' },
          { q: 'Apa perbedaan utama antara saat Anda berhasil di momen pengecualian itu dibandingkan saat masalah ini muncul?', f: 'Ekstrak "resep rahasia" yang sudah terbukti bekerja pada diri Coachee.' },
          { q: 'Bagaimana cara Anda mereplikasi sebagian kecil dari strategi momen berhasil tersebut ke minggu ini?', f: 'Buat strategi menjadi konkret dan terukur.' }
        ]
      },
      {
        id: 10, zone: 'VEHICLE', zoneLabel: 'ZONA 3 • VEHICLE (4/8)', color: 'indigo',
        title: 'Value (Chunk Up)',
        subtitle: 'Menggali motivasi intrinsik terdalam (WHY / What is it for me?) agar Coachee tergerak dari dalam.',
        tech: 'Chunk Up / Values',
        whisper: 'Tanyakan berulang 2–3 kali ("Setelah Anda memperoleh itu, lalu apa yang lebih berharga yang Anda dapatkan?") hingga menyentuh Core Value.',
        cards: [
          { q: 'Apa yang terjadi setelah Anda mencapai tujuan (X) ini? Dan setelah hal itu tercapai, nilai berharga apa lagi yang Anda peroleh?', f: 'Lakukan Chunk Up 3 tingkat hingga menemukan emosi/nilai inti.' },
          { q: 'Mengapa tujuan ini benar-benar penting bagi hidup, keluarga, atau peran kepemimpinan Anda saat ini?', f: 'Pastikan motivasi datang dari dalam (intrinsic), bukan sekadar tuntutan luar.' },
          { q: 'Apa yang akan terjadi pada diri Anda 3 tahun ke depan jika tujuan ini berhasil terwujud dibanding jika tidak ada perubahan apa pun?', f: 'Sentuh motivasi Moving Toward & Moving Away.' }
        ]
      },
      {
        id: 11, zone: 'VEHICLE', zoneLabel: 'ZONA 3 • VEHICLE (5/8)', color: 'indigo',
        title: 'What If & Reframing',
        subtitle: 'Pertanyaan kreatif "Apa yang terjadi bila..." + Reframing Meaning/Context & ubah Limiting Belief.',
        tech: 'Creative & Reframing',
        whisper: 'Ajak Coachee jadi "filsuf bagi dirinya sendiri". Bila muncul Limiting Belief (Form 11), gunakan Reframing (Meaning/Context) dengan persetujuan + "meskipun demikian...".',
        cards: [
          { q: 'WHAT IF: Apa yang terjadi bila seluruh rasa takut atau batasan yang Anda bayangkan hari ini tiba-tiba tidak ada? Langkah berani apa yang akan Anda ambil?', f: 'Buka kondisi meta dan kreativitas tanpa sensor.' },
          { q: 'REFRAMING: Keyakinan membatasi (Limiting Belief) apa yang sering menahan Anda? Jika dilihat dari sudut pandang baru, makna positif apa yang tersembunyi di situ?', f: 'Catat transformasi Limiting Belief → Empowering Belief di tab Alat.' },
          { q: 'WHAT IF (MENTOR): Andaikan tokoh panutan yang paling Anda kagumi berada di posisi Anda sekarang, ide tak terduga apa yang akan ia coba?', f: 'Modeling perilaku unggul (NLP Modeling).' }
        ]
      },
      {
        id: 12, zone: 'VEHICLE', zoneLabel: 'ZONA 3 • VEHICLE (6/8)', color: 'indigo',
        title: 'Process (Chunk Down)',
        subtitle: 'Prinsip "Begin with the end in mind": memecah tujuan dari ujung mundur ke langkah pertama yang mudah.',
        tech: 'Chunk Down / Backtrack',
        whisper: 'Mulai dari titik Arrival, lalu tarik mundur: "Apa yang perlu terjadi tepat sebelum X?" hingga ketemu langkah awal super ringan (First Steps).',
        cards: [
          { q: 'Mulailah dari hasil akhir (X) yang Anda inginkan: hal apa saja yang perlu terjadi tepat sebelum X terwujud?', f: 'Tarik mundur bertahap sampai menemukan langkah pertama hari ini.' },
          { q: 'Jika tujuan besar ini dipecah menjadi 3 tonggak (milestone) kecil, apa langkah paling mudah yang bisa diselesaikan dalam 24–48 jam ke depan?', f: 'Langkah awal yang mudah memperbesar nilai F di Change Equation.' },
          { q: 'Apa sumber atau pemicu utama agar proses ini bisa mulai bergulir secara konsisten tanpa menunggu kondisi sempurna?', f: 'Ubah rencana abstrak menjadi rutinitas terukur.' }
        ]
      },
      {
        id: 13, zone: 'VEHICLE', zoneLabel: 'ZONA 3 • VEHICLE (7/8)', color: 'indigo',
        title: 'Critique (Perceptual)',
        subtitle: 'Mencermati ide dari ragam sudut pandang (Perceptual Position) & Force Field Analysis (Kurt Lewin).',
        tech: 'Perceptual Position',
        whisper: 'Kritik paling nyaman datang dari diri sendiri. Ajak Coachee berpindah posisi mental: Posisi 1 (Diri), Posisi 2 (Orang Kritis/Atasan/Klien), Posisi 3 (Pengamat Netral).',
        cards: [
          { q: 'Dari sudut pandang pihak yang paling kritis (Atasan, Klien, Tim, atau Pasangan), apa keberatan terbesar mereka terhadap rencana Anda, dan apa yang perlu disempurnakan?', f: 'Uji ekologi: siapa saja yang terdampak oleh rencana ini?' },
          { q: 'FORCE FIELD ANALYSIS: Apa 2 kekuatan pendorong (Driving Forces) terbesar dan 2 penghambat (Restraining Forces) terbesar rencana Anda? Bagaimana cara mengurangi penghambatnya?', f: 'Rujuk Teori Medan Kurt Lewin (Manual NCA hlm. 7–8).' },
          { q: 'Jika Anda berdiri sebagai pengamat objektif dari luar, celah risiko apa yang terlihat dan bagaimana rencana cadangannya?', f: 'Perkuat rencana agar siap menghadapi fase Chaos (Satir Model).' }
        ]
      },
      {
        id: 14, zone: 'VEHICLE', zoneLabel: 'ZONA 3 • VEHICLE (8/8)', color: 'indigo',
        title: 'Wild Card: NLP Power',
        subtitle: 'Stasiun kejutan: bongkar filter bahasa (Meta Model) atau tantangan menggugah (Frank Farrelly).',
        tech: 'Meta Model / Provocative',
        whisper: 'Pilih sesuai kedalaman rapport: pakai Meta Model jika Coachee masih kabur/generalisasi, atau Frank Farrelly Provocative (dengan humor & empati) jika Coachee perlu disentil tanggung jawabnya.',
        cards: [
          { q: 'META MODEL CHALLENGE: Perhatikan satu kalimat asumsi Anda tadi ("Semua orang...", "Saya tidak bisa..."). Siapa persisnya, kapan, dan apa bukti nyatanya?', f: 'Gunakan 10 Pertanyaan Jurnalistik (What, Who, When, Where, How Much, How Far).' },
          { q: 'PROVOCATIVE CHALLENGE (Frank Farrelly): Sejujurnya, keuntungan tersembunyi apa yang membuat Anda selama ini betah mempertahankan masalah ini?', f: 'Sampaikan dengan hangat & sedikit humor agar membangkitkan rasa tanggung jawab.' },
          { q: 'NEUROLOGICAL LEVELS CHECK: Apakah perubahan ini hanya di level perilaku/lingkungan, atau sudah menyentuh Identitas ("Saya adalah pribadi yang...")?', f: 'Selaraskan Lingkungan → Perilaku → Kemampuan → Keyakinan → Identitas → Spiritual.' }
        ]
      },
      {
        id: 15, zone: 'ARRIVAL', zoneLabel: 'ZONA 4 • ARRIVAL (1/2)', color: 'rose',
        title: 'Action Plan & Tugas',
        subtitle: 'Menyusun Rencana Tindakan SMART (Form 5) dan menarik kartu Tugas Coaching (Congruent/Incongruent).',
        tech: 'Form 5 & Assignments',
        whisper: 'Pastikan ada komitmen spesifik (Apa, Kapan, Ukuran Sukses, Hambatan & Solusi). Tarik 1 kartu dari Dek Tugas Coaching di bawah papan!',
        cards: [
          { q: 'RENCANA TINDAKAN (FORM 5): Apa 1–3 tindakan spesifik yang akan Anda lakukan minggu ini, kapan target waktunya, dan bagaimana Anda mengukur keberhasilannya?', f: 'Tulis langsung di kolom Action Plan (tab Alat & Catatan).' },
          { q: 'KOMITMEN PENGAWALAN: Siapa yang akan menjadi partner akuntabilitas Anda, dan dukungan apa yang Anda butuhkan agar rencana ini tidak berhenti di tengah jalan?', f: 'Cek ulang 7 syarat Form 5 (Positif, VAK, Konteks, Spesifik, Kendali, Sumber daya, Ekologis).' },
          { q: 'TUGAS COACHING: Tarik 1 kartu dari Dek "Tugas Coaching" di bawah papan untuk mendapatkan eksperimen nyata pasca-sesi!', f: 'Diskusikan kesediaan Coachee menjalankan tugas Congruent/Incongruent tersebut.' }
        ]
      },
      {
        id: 16, zone: 'ARRIVAL', zoneLabel: 'ZONA 4 • ARRIVAL (2/2)', color: 'rose',
        title: 'Arrival & Perayaan',
        subtitle: 'Cek Hasil Akhir, ukur kenaikan Progress Scale (0–10), Perayaan Kesuksesan, dan Refleksi (Form 6 & 7).',
        tech: 'Future Pacing & Closure',
        whisper: 'Ukur ulang Skala 0–10 untuk melihat lonjakan progres! Klik "Ringkasan Sesi" di atas untuk menyalin laporan Action Plan bagi Coachee.',
        cards: [
          { q: 'CEK HASIL AKHIR & SKALA: Sekarang di skala 0–10, di angka berapa Anda berada? Dapatkah perubahan pertama ini dimulai sekarang juga?', f: 'Update slider Progress Scale dan rayakan kenaikan poinnya!' },
          { q: 'PERAYAAN KESUKSESAN: Ketika langkah awal ini berhasil Anda tuntaskan minggu depan, dengan cara bermakna apa Anda akan merayakannya?', f: 'Future Pacing: jangkar rasa bangga dan syukur.' },
          { q: 'REFLEKSI & EVALUASI (FORM 6 & 7): Apa 1 insight terbesar yang paling berbekas bagi Anda dari perjalanan coaching hari ini?', f: 'Tutup sesi dengan apresiasi dan jadwalkan sesi tindak lanjut (Form 2).' }
        ]
      }
    ];

    const SEGMENT_CASES = {
      business: [
        { q: '[KASUS BISNIS • OMZET VS PROFIT] Omzet bisnis Anda naik 40% dalam 6 bulan terakhir, tetapi saldo kas justru menipis dan Anda makin kelelahan mengurus operasional harian. Sebagai Business Coach/Owner, masalah mana yang Anda ranking #1 dan keputusan apa yang diambil minggu ini?', f: 'Bedah memakai 5 Pilar Bisnis (Financial, Proses Bisnis, SDM) & Chunk Down langkah pertama.' },
        { q: '[KASUS BISNIS • KETERGANTUNGAN OWNER] Setiap kali Anda cuti 3 hari, komplain pelanggan melonjak dan tim selalu menelepon untuk keputusan kecil. Bagaimana Anda mengubah kondisi ini menjadi Well-Formed Outcome 90 hari?', f: 'Uji dengan Change Equation (D×V×F > R): apa yang sebenarnya menahan Anda melepas kendali?' },
        { q: '[KASUS BISNIS • PERANG HARGA] Kompetitor baru memangkas harga 25% sehingga 2 klien lama mulai meminta diskon besar. Dari sudut pandang Customer, Marketing, dan Financial, langkah strategis apa yang paling sehat?', f: 'Gunakan Perceptual Position (Diri, Klien Kritis, Pengamat Netral) sebelum memutuskan.' },
        { q: '[KASUS BISNIS • KEBOCORAN & TIM] Anda mencurigai ada kebocoran stok/biaya di cabang atau gudang, namun kepala operasionalnya adalah orang lama yang sangat loyal. Bagaimana strategi percakapan dan perbaikan sistemnya?', f: 'Ubah kalimat Problem menjadi Outcome sistem kontrol yang objektif dan ekologis.' },
        { q: '[KASUS BISNIS • STAGNASI MARKETING] Biaya iklan digital terus naik sementara jumlah prospek berkualitas turun. Upaya lama mana yang harus segera dihentikan (Coping) dan aset pelanggan lama mana yang belum dimanfaatkan (Resources)?', f: 'Rancang 1 eksperimen retensi/referral dalam 7 hari ke depan.' }
      ],
      managerial: [
        { q: '[KASUS MANAJERIAL • STAF SENIOR MENOLAK TUGAS] Karyawan paling senior dan kompeten di tim Anda menolak proyek baru dengan nada defensif karena merasa beban kerjanya tidak adil (Inventori 1 #8 & #20). Gaya Kepemimpinan Situasional apa yang paling tepat dan apa kalimat pembuka Anda?', f: 'Bandingkan efek gaya Telling vs Participating/Selling, lalu latih respon Accept–Utilize.' },
        { q: '[KASUS MANAJERIAL • STAR PERFORMER TIBA-TIBA TURUN] Anggota tim yang biasanya sangat produktif dan tepat waktu tiba-tiba terlambat menyerahkan 2 laporan penting berturut-turut (Inventori 1 #1 & Form 17). Bagaimana Anda menggali akarnya tanpa menghakimi?', f: 'Cek apakah pemicunya di area Performance/Peraturan atau Fisik/Keuangan/Psikis.' },
        { q: '[KASUS MANAJERIAL • KARYAWAN BARU SEMANGAT TAPI BINGUNG] Staf baru sangat antusias belajar, tetapi belum memahami standar format laporan penting yang tenggatnya minggu depan (Inventori 1 #2 & #13). Langkah penyeliaan spesifik apa yang Anda terapkan?', f: 'Terapkan gaya Telling/Directing yang jelas tanpa memadamkan antusiasmenya.' },
        { q: '[KASUS MANAJERIAL • KONFLIK LINTAS TIM] Atasan sering melimpahkan pekerjaan divisi lain yang tak tuntas ke tim Anda, membuat tim Anda burnout dan manajer lain tampak menjauh (Latihan 11 #4). Bagaimana Anda melakukan Reframing dan negosiasi ulang batas kerja?', f: 'Gunakan Meta Model untuk memetakan fakta beban kerja lalu susun skenario percakapan asertif.' },
        { q: '[KASUS MANAJERIAL • RAPAT PASIF & KURANG INISIATIF] Saat Anda berhalangan hadir atau terlambat 30 menit, rapat tim tidak kunjung dimulai dan tim menunggu arahan penuh dari Anda (Inventori 1 #10). Perubahan budaya delegasi apa yang perlu Anda bangun mulai pekan ini?', f: 'Chunk Down 1 peran kepemimpinan rapat yang langsung didelegasikan ke anggota tim.' }
      ],
      life: [
        { q: '[KASUS LIFE • KARIR VS KELUARGA] Skor Karir & Keuangan Anda mencapai 8/10, namun skor Keluarga dan Kesehatan turun ke 4/10. Langkah mikro apa yang bisa menggeser skor terendah naik +1 tanpa mengorbankan prestasi kerja?', f: 'Gunakan Roda Hidup dan Value (Chunk Up) untuk menyelaraskan prioritas.' },
        { q: '[KASUS LIFE • BUNTU & MENUNDA] Anda tahu persis perubahan baik apa yang perlu dimulai, tetapi selalu tertunda selama berbulan-bulan. Jika memakai Change Equation (D×V×F > R), komponen mana yang paling lemah?', f: 'Kecilkan First Step (F) hingga bisa dilakukan dalam 15 menit hari ini.' }
      ],
      executive: [
        { q: '[KASUS EXECUTIVE • SILO DIREKSI] Dua direktur utama berbeda pandangan tajam soal ekspansi produk vs efisiensi biaya sehingga keputusan strategis tertahan 2 kuartal. Bagaimana Anda menyelaraskan mereka pada poros ROI & budaya organisasi?', f: 'Gunakan Perceptual Position dan Chunk Up ke tujuan bersama level organisasi.' },
        { q: '[KASUS EXECUTIVE • TRANSFORMASI BUDAYA] Strategi baru perusahaan bagus di atas kertas, tetapi ditolak diam-diam oleh lapisan manajer menengah (fase Resistance–Chaos). Intervensi kepemimpinan puncak apa yang paling menentukan?', f: 'Petakan Driving vs Restraining Forces (Kurt Lewin).' }
      ],
      psychological: [
        { q: '[KASUS PSIKOLOGIS • BURNOUT RINGAN] Anda merasa energi terkuras setiap bangun pagi dan mulai sinis terhadap rekan kerja (Inventori 3 Burnout). Batas sehat (boundary) dan kebiasaan pemulihan apa yang bisa dimulai minggu ini?', f: 'Ukur skala 0–10 dan pastikan rambu keselamatan jika butuh bantuan profesional.' }
      ]
    };

    const POWER_DECKS = {
      clean: {
        label: 'CLEAN LANGUAGE (DAVID GROVE)',
        tech: 'Tanpa Mengotori Lanskap Mental',
        whisper: 'Ulangi kata Coachee persis apa adanya, lalu sambungkan dengan pertanyaan Clean Language ini tanpa menambahkan opini Coach.',
        cards: [
          { q: '(Bentuk) "Dan [kata Coachee], kira-kira seperti apakah [X] itu? Dan adakah hal lainnya tentang [X]?"', f: 'Gali detail visual, auditori, dan kinestetik (VAKOG).' },
          { q: '(Lokasi) "Dan di manakah [X] itu? Dan di mana persisnya [X] berada?"', f: 'Bantu Coachee memetakan posisi mental/tubuh dari rasa atau ide tersebut.' },
          { q: '(Value) "Dan apa yang terjadi setelah [X]? Setelah [X], lalu terjadi apa?"', f: 'Arahkan Coachee melihat dampak jangka panjang.' },
          { q: '(Proses) "Dan apa yang perlu terjadi sebelum [X]? Dan [X] itu sumbernya apa?"', f: 'Bantu Coachee menemukan prasyarat munculnya solusi.' },
          { q: '(Hubungan) "Dan apa hubungan antara [X] dengan [Y]? Sementara terjadi [X], apa yang terjadi dengan [Y]?"', f: 'Hubungkan dua elemen kunci dalam cerita Coachee.' }
        ]
      },
      meta: {
        label: 'META MODEL (BONGKAR FILTER)',
        tech: 'Deletion • Distortion • Generalization',
        whisper: 'Gunakan 10 Pertanyaan Jurnalistik saat Coachee menggunakan kalimat kabur, menyamaratakan, atau menghapus informasi penting.',
        cards: [
          { q: '(Bongkar Generalisasi) "Apakah benar SELALU / SEMUA ORANG begitu? Pernahkah ada satu kali saja yang berbeda?"', f: 'Ubah keyakinan absolut menjadi lebih fleksibel.' },
          { q: '(Bongkar Deletion) "Dibandingkan dengan apa? Siapa persisnya yang Anda maksud, dan bagaimana persisnya hal itu terjadi?"', f: 'Lengkapi informasi yang terhapus dari cerita.' },
          { q: '(Bongkar Mind Reading) "Bagaimana persisnya Anda tahu bahwa ia berpikir demikian? Apa bukti indrawi yang Anda lihat atau dengar?"', f: 'Pisahkan fakta observasi dari asumsi pribadi.' },
          { q: '(Kuantifikasi) "Seberapa banyak, seberapa lama, dan seberapa jauh hal itu berdampak pada target utama Anda?"', f: 'Ubah kecemasan emosional menjadi ukuran objektif.' }
        ]
      },
      reframe: {
        label: 'REFRAMING & PROVOCATIVE',
        tech: 'Meaning/Context Reframe • Frank Farrelly',
        whisper: 'Langkah Reframing (Latihan 11): (1) Hadapi keluhan dengan persetujuan, (2) Pakai kata hubung "meskipun demikian", (3) Ubah Makna atau Konteksnya.',
        cards: [
          { q: '(Meaning Reframe) "Keluhan Anda berpola Jika X maka Y. Makna baru apa yang lebih memberdayakan yang juga benar tentang peristiwa X itu?"', f: 'Contoh: Atasan yang sering mengkritik = sangat peduli pada mutu karya Anda.' },
          { q: '(Context Reframe) "Anda merasa diri terlalu [sifat X]. Dalam situasi atau konteks apa justru sifat [X] itu menjadi kekuatan luar biasa?"', f: 'Contoh: "Terlalu santai" = tenang dan tidak panik saat krisis.' },
          { q: '(Provocative — Frank Farrelly) "Kalau masalah ini begitu berat, mengapa tidak Anda nikmati saja terus sampai tahun depan? Apa yang membuat Anda akhirnya memilih berhenti?"', f: 'Gunakan dengan senyum & kehangatan untuk memicu tekad berubah dari dalam.' }
        ]
      },
      assignment: {
        label: 'TUGAS COACHING (PASCA SESI)',
        tech: 'Congruent & Incongruent Tasks (hlm. 39)',
        whisper: 'Pilih tugas yang sesuai dengan gaya motivasi Coachee (Manual NCA hlm. 39) agar proses belajar berlanjut di dunia nyata.',
        cards: [
          { q: '(Congruent • Jurnal) Tulis jurnal harian 5 menit setiap malam selama 7 hari: catat 1 hal yang berhasil hari ini dan 1 momen pengecualian positif.', f: 'Cocok untuk membangun kesadaran progres & Empowering Self-Talk.' },
          { q: '(Congruent • Latihan Asertif) Lakukan 1 percakapan asertif yang selama ini ditunda dalam 72 jam ke depan menggunakan pola Accept–Utilize.', f: 'Cocok untuk Managerial, Executive, & Life Coaching.' },
          { q: '(Congruent • Relaksasi/Refleksi) Luangkan 15 menit tanpa gawai (jalan kaki, olahraga, meditasi, atau dzikir) untuk memvisualisasikan Outcome (VAKOG) sebelum memulai hari.', f: 'Menguatkan State of Mind (Thinking–Feeling–Physiology).' },
          { q: '(Incongruent • Symbolic Task) Pilih 1 benda kecil di meja kerja Anda sebagai simbol komitmen baru. Setiap kali menyentuhnya, lakukan 1 tindakan mikro menuju target.', f: 'Memanfaatkan jangkar simbolik (David Grove / Milton Model).' },
          { q: '(Incongruent • Paradoxical) Selama 3 hari ke depan, jadwalkan khusus 10 menit pukul 17.00 hanya untuk "mengeluh total" di atas kertas—di luar jam itu, fokus penuh pada solusi.', f: 'Memutus pola otomatis keluhan dengan Paradoxical Intention.' }
        ]
      }
    };

    // ==================== STATE ====================
    const STORAGE_KEY = 'nlp_coach_vehicle_state_v1';
    const SEGMENT_KEYS = Object.keys(SEGMENTS);
    const TAB_KEYS = ['board', 'tools', 'guide'];
    const DECK_TYPES = ['station', 'segment', 'case', 'clean', 'meta', 'reframe', 'assignment'];
    const MAX_PLAYERS = 6;
    const MAX_TEXT = 2000;

    function clampInt(value, min, max, fallback) {
      const n = Number(value);
      if (!Number.isFinite(n)) return fallback;
      return Math.min(max, Math.max(min, Math.round(n)));
    }

    function createActionPlan() {
      return { limiting: '', empowering: '', outcome: '', steps: '', celebration: '' };
    }

    function normalizeActionPlan(raw) {
      const plan = createActionPlan();
      if (raw && typeof raw === 'object') {
        Object.keys(plan).forEach(key => {
          if (typeof raw[key] === 'string') plan[key] = raw[key].slice(0, MAX_TEXT);
        });
      }
      return plan;
    }

    // Action Plan bersifat personal (Form 5), jadi menempel pada tiap pemain.
    function createPlayer(index, name, previous) {
      const prev = previous || {};
      return {
        id: index,
        name: (typeof name === 'string' && name.trim() ? name.trim() : `Coachee ${index + 1}`).slice(0, 40),
        tile: clampInt(prev.tile, 1, TILES.length, 1),
        color: PLAYER_COLORS[index % PLAYER_COLORS.length],
        scaleStart: clampInt(prev.scaleStart, 0, 10, 4),
        scaleCurrent: clampInt(prev.scaleCurrent, 0, 10, 4),
        scaleTarget: clampInt(prev.scaleTarget, 0, 10, 8),
        actionPlan: normalizeActionPlan(prev.actionPlan)
      };
    }

    let state = {
      segment: 'business',
      mode: 'guided', // 'guided' | 'group'
      coachWhisper: true,
      soundEnabled: true,
      activeTab: 'board', // 'board' | 'tools' | 'guide'
      currentTurn: 0,
      selectedTileId: 1,
      activeDeckType: 'station', // 'station' | 'segment' | 'case' | 'clean' | 'meta' | 'reframe' | 'assignment'
      promptIndex: 0,
      players: [createPlayer(0, 'Coachee 1')],
      notes: [],
      changeEq: { d: 7, v: 7, f: 6, r: 5 }
    };

    function currentPlayer() {
      return state.players[state.currentTurn] || state.players[0];
    }

    // ==================== AUDIO (WEB AUDIO API) ====================
    let audioCtx = null;
    let noiseBuffer = null;

    function ensureAudio() {
      if (!state.soundEnabled) return null;
      try {
        if (!audioCtx) audioCtx = new (window.AudioContext || window.webkitAudioContext)();
        if (audioCtx.state === 'suspended') audioCtx.resume();
        return audioCtx;
      } catch (e) {
        return null;
      }
    }

    function playTone(freq, duration = 0.09, type = 'sine', vol = 0.08, delay = 0) {
      const ctx = ensureAudio();
      if (!ctx) return;
      try {
        const t = ctx.currentTime + delay;
        const osc = ctx.createOscillator();
        const gain = ctx.createGain();
        osc.type = type;
        osc.frequency.setValueAtTime(freq, t);
        gain.gain.setValueAtTime(vol, t);
        gain.gain.exponentialRampToValueAtTime(0.001, t + duration);
        osc.connect(gain);
        gain.connect(ctx.destination);
        osc.start(t);
        osc.stop(t + duration);
      } catch (e) {}
    }

    // Noise pendek untuk bunyi "kayu/plastik": dipakai dadu dan langkah pion.
    function playNoise(options) {
      const opts = options || {};
      const { duration = 0.05, vol = 0.06, freq = 1600, q = 1.6, type = 'bandpass', delay = 0 } = opts;
      const ctx = ensureAudio();
      if (!ctx) return;
      try {
        if (!noiseBuffer || noiseBuffer.sampleRate !== ctx.sampleRate) {
          const len = Math.floor(ctx.sampleRate * 0.4);
          noiseBuffer = ctx.createBuffer(1, len, ctx.sampleRate);
          const data = noiseBuffer.getChannelData(0);
          for (let i = 0; i < len; i++) data[i] = Math.random() * 2 - 1;
        }
        const t = ctx.currentTime + delay;
        const src = ctx.createBufferSource();
        src.buffer = noiseBuffer;
        const filter = ctx.createBiquadFilter();
        filter.type = type;
        filter.frequency.setValueAtTime(freq, t);
        filter.Q.setValueAtTime(q, t);
        const gain = ctx.createGain();
        gain.gain.setValueAtTime(vol, t);
        gain.gain.exponentialRampToValueAtTime(0.001, t + duration);
        src.connect(filter);
        filter.connect(gain);
        gain.connect(ctx.destination);
        src.start(t);
        src.stop(t + duration);
      } catch (e) {}
    }

    // Kocokan dadu dalam cangkir: dentuman awal + gemeretak acak makin keras mendekati mendarat.
    function playDiceShake(duration = 720) {
      if (!state.soundEnabled) return;
      playTone(150, 0.14, 'sine', 0.1);
      playNoise({ duration: 0.12, vol: 0.06, freq: 600, q: 0.9, type: 'lowpass' });

      const gap = 64;
      const ticks = Math.max(2, Math.round(duration / gap));
      for (let i = 0; i < ticks; i++) {
        const closeness = i / ticks; // makin akhir makin dekat ke meja
        playNoise({
          delay: (i * gap + Math.random() * 20) / 1000,
          duration: 0.03 + closeness * 0.02,
          vol: 0.03 + closeness * 0.045,
          freq: 1500 + Math.random() * 2300,
          q: 2.4
        });
      }

      // Ketukan terakhir: sisi dadu menghantam meja.
      playNoise({ delay: Math.max(0, duration - 90) / 1000, duration: 0.1, vol: 0.09, freq: 900, q: 1.2 });
    }

    // Dadu mendarat: hentakan rendah + klik kayu + kilau kecil sebagai konfirmasi angka.
    function playDiceLand() {
      if (!state.soundEnabled) return;
      playTone(118, 0.18, 'sine', 0.18);
      playNoise({ duration: 0.14, vol: 0.13, freq: 620, q: 1, type: 'lowpass' });
      playNoise({ delay: 0.012, duration: 0.05, vol: 0.1, freq: 2700, q: 2.2 });
      playTone(784, 0.1, 'triangle', 0.075, 0.07);
      playTone(1174.66, 0.14, 'triangle', 0.065, 0.16);
    }

    // Langkah pion: ketukan kayu pendek, nadanya naik tiap petak agar terasa maju.
    function playStepSound(step = 0) {
      if (!state.soundEnabled) return;
      const base = 330 + Math.min(step, 6) * 24;
      playNoise({ duration: 0.045, vol: 0.055, freq: 1500 + Math.random() * 600, q: 1.6 });
      playTone(base, 0.08, 'triangle', 0.085);
      playTone(base * 0.5, 0.11, 'sine', 0.06);
    }

    function playCelebrationSound() {
      playTone(523.25, 0.12, 'triangle', 0.1);
      setTimeout(() => playTone(659.25, 0.12, 'triangle', 0.1), 110);
      setTimeout(() => playTone(783.99, 0.22, 'triangle', 0.12), 220);
    }

    // ==================== PERSISTENCE ====================
    function saveState() {
      try {
        localStorage.setItem(STORAGE_KEY, JSON.stringify(state));
      } catch (e) {}
    }

    // Validasi ketat: localStorage bisa berisi state versi lama atau data rusak.
    function normalizeState(raw) {
      if (!raw || typeof raw !== 'object' || !Array.isArray(raw.players) || raw.players.length === 0) {
        return null;
      }

      const players = raw.players.slice(0, MAX_PLAYERS).map((p, i) =>
        createPlayer(i, typeof p?.name === 'string' ? p.name : '', p)
      );

      // Migrasi v1: actionPlan dulu global, sekarang menempel ke tiap pemain.
      if (raw.actionPlan && typeof raw.actionPlan === 'object') {
        players.forEach(p => {
          if (Object.values(p.actionPlan).every(v => v === '')) {
            p.actionPlan = normalizeActionPlan(raw.actionPlan);
          }
        });
      }

      const notes = Array.isArray(raw.notes)
        ? raw.notes
            .filter(n => n && typeof n.text === 'string' && n.text.trim() !== '')
            .slice(0, 200)
            .map(n => ({
              player: String(n.player || '').slice(0, 40),
              station: String(n.station || '').slice(0, 80),
              text: String(n.text).slice(0, MAX_TEXT)
            }))
        : [];

      return {
        segment: SEGMENT_KEYS.includes(raw.segment) ? raw.segment : 'business',
        mode: raw.mode === 'group' ? 'group' : 'guided',
        coachWhisper: raw.coachWhisper !== false,
        soundEnabled: raw.soundEnabled !== false,
        activeTab: TAB_KEYS.includes(raw.activeTab) ? raw.activeTab : 'board',
        currentTurn: clampInt(raw.currentTurn, 0, players.length - 1, 0),
        selectedTileId: clampInt(raw.selectedTileId, 1, TILES.length, 1),
        activeDeckType: DECK_TYPES.includes(raw.activeDeckType) ? raw.activeDeckType : 'station',
        promptIndex: clampInt(raw.promptIndex, 0, 99, 0),
        players,
        notes,
        changeEq: {
          d: clampInt(raw.changeEq?.d, 1, 10, 7),
          v: clampInt(raw.changeEq?.v, 1, 10, 7),
          f: clampInt(raw.changeEq?.f, 1, 10, 6),
          r: clampInt(raw.changeEq?.r, 1, 10, 5)
        }
      };
    }

    function loadState() {
      try {
        const raw = localStorage.getItem(STORAGE_KEY);
        if (!raw) return;
        const normalized = normalizeState(JSON.parse(raw));
        if (normalized) state = normalized;
      } catch (e) {}
    }

    // ==================== UI HELPERS ====================
    const prefersReducedMotion = () => window.matchMedia('(prefers-reduced-motion: reduce)').matches;

    let toastTimer = null;
    function showToast(msg) {
      const el = document.getElementById('toast');
      el.textContent = msg;
      el.classList.remove('hidden');
      clearTimeout(toastTimer);
      toastTimer = setTimeout(() => el.classList.add('hidden'), 2600);
    }

    const ICON_BODIES = {"arrow-right": "<path d=\"M5 12h14\"/><path d=\"m12 5 7 7-7 7\"/>", "book-open": "<path d=\"M12 7v14\"/><path d=\"M3 18a1 1 0 0 1-1-1V4a1 1 0 0 1 1-1h5a4 4 0 0 1 4 4 4 4 0 0 1 4-4h5a1 1 0 0 1 1 1v13a1 1 0 0 1-1 1h-6a3 3 0 0 0-3 3 3 3 0 0 0-3-3z\"/>", "chevron-left": "<path d=\"m15 18-6-6 6-6\"/>", "compass": "<circle cx=\"12\" cy=\"12\" r=\"10\"/><path d=\"m16.24 7.76-1.804 5.411a2 2 0 0 1-1.265 1.265L7.76 16.24l1.804-5.411a2 2 0 0 1 1.265-1.265z\"/>", "copy": "<rect width=\"14\" height=\"14\" x=\"8\" y=\"8\" rx=\"2\" ry=\"2\"/><path d=\"M4 16c-1.1 0-2-.9-2-2V4c0-1.1.9-2 2-2h10c1.1 0 2 .9 2 2\"/>", "dices": "<rect width=\"12\" height=\"12\" x=\"2\" y=\"10\" rx=\"2\" ry=\"2\"/><path d=\"m17.92 14 3.5-3.5a2.24 2.24 0 0 0 0-3l-5-4.92a2.24 2.24 0 0 0-3 0L10 6\"/><path d=\"M6 18h.01\"/><path d=\"M10 14h.01\"/><path d=\"M15 6h.01\"/><path d=\"M18 9h.01\"/>", "eye": "<path d=\"M2.062 12.348a1 1 0 0 1 0-.696 10.75 10.75 0 0 1 19.876 0 1 1 0 0 1 0 .696 10.75 10.75 0 0 1-19.876 0\"/><circle cx=\"12\" cy=\"12\" r=\"3\"/>", "eye-off": "<path d=\"M10.733 5.076a10.744 10.744 0 0 1 11.205 6.575 1 1 0 0 1 0 .696 10.747 10.747 0 0 1-1.444 2.49\"/><path d=\"M14.084 14.158a3 3 0 0 1-4.242-4.242\"/><path d=\"M17.479 17.499a10.75 10.75 0 0 1-15.417-5.151 1 1 0 0 1 0-.696 10.75 10.75 0 0 1 4.446-5.143\"/><path d=\"m2 2 20 20\"/>", "file-text": "<path d=\"M6 22a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h8a2.4 2.4 0 0 1 1.704.706l3.588 3.588A2.4 2.4 0 0 1 20 8v12a2 2 0 0 1-2 2z\"/><path d=\"M14 2v5a1 1 0 0 0 1 1h5\"/><path d=\"M10 9H8\"/><path d=\"M16 13H8\"/><path d=\"M16 17H8\"/>", "map": "<path d=\"M14.106 5.553a2 2 0 0 0 1.788 0l3.659-1.83A1 1 0 0 1 21 4.619v12.764a1 1 0 0 1-.553.894l-4.553 2.277a2 2 0 0 1-1.788 0l-4.212-2.106a2 2 0 0 0-1.788 0l-3.659 1.83A1 1 0 0 1 3 19.381V6.618a1 1 0 0 1 .553-.894l4.553-2.277a2 2 0 0 1 1.788 0z\"/><path d=\"M15 5.764v15\"/><path d=\"M9 3.236v15\"/>", "settings-2": "<path d=\"M14 17H5\"/><path d=\"M19 7h-9\"/><circle cx=\"17\" cy=\"17\" r=\"3\"/><circle cx=\"7\" cy=\"7\" r=\"3\"/>", "shield-check": "<path d=\"M20 13c0 5-3.5 7.5-7.66 8.95a1 1 0 0 1-.67-.01C7.5 20.5 4 18 4 13V6a1 1 0 0 1 1-1c2 0 4.5-1.2 6.24-2.72a1.17 1.17 0 0 1 1.52 0C14.51 3.81 17 5 19 5a1 1 0 0 1 1 1z\"/><path d=\"m9 12 2 2 4-4\"/>", "shuffle": "<path d=\"m18 14 4 4-4 4\"/><path d=\"m18 2 4 4-4 4\"/><path d=\"M2 18h1.973a4 4 0 0 0 3.3-1.7l5.454-8.6a4 4 0 0 1 3.3-1.7H22\"/><path d=\"M2 6h1.972a4 4 0 0 1 3.6 2.2\"/><path d=\"M22 18h-6.041a4 4 0 0 1-3.3-1.8l-.359-.45\"/>", "skip-forward": "<path d=\"M21 4v16\"/><path d=\"M6.029 4.285A2 2 0 0 0 3 6v12a2 2 0 0 0 3.029 1.715l9.997-5.998a2 2 0 0 0 .003-3.432z\"/>", "sliders": "<path d=\"M10 5H3\"/><path d=\"M12 19H3\"/><path d=\"M14 3v4\"/><path d=\"M16 17v4\"/><path d=\"M21 12h-9\"/><path d=\"M21 19h-5\"/><path d=\"M21 5h-7\"/><path d=\"M8 10v4\"/><path d=\"M8 12H3\"/>", "trash-2": "<path d=\"M10 11v6\"/><path d=\"M14 11v6\"/><path d=\"M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6\"/><path d=\"M3 6h18\"/><path d=\"M8 6V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2\"/>", "volume-2": "<path d=\"M11 4.702a.705.705 0 0 0-1.203-.498L6.413 7.587A1.4 1.4 0 0 1 5.416 8H3a1 1 0 0 0-1 1v6a1 1 0 0 0 1 1h2.416a1.4 1.4 0 0 1 .997.413l3.383 3.384A.705.705 0 0 0 11 19.298z\"/><path d=\"M16 9a5 5 0 0 1 0 6\"/><path d=\"M19.364 18.364a9 9 0 0 0 0-12.728\"/>", "volume-x": "<path d=\"M11 4.702a.705.705 0 0 0-1.203-.498L6.413 7.587A1.4 1.4 0 0 1 5.416 8H3a1 1 0 0 0-1 1v6a1 1 0 0 0 1 1h2.416a1.4 1.4 0 0 1 .997.413l3.383 3.384A.705.705 0 0 0 11 19.298z\"/><line x1=\"22\" x2=\"16\" y1=\"9\" y2=\"15\"/><line x1=\"16\" x2=\"22\" y1=\"9\" y2=\"15\"/>", "x": "<path d=\"M18 6 6 18\"/><path d=\"m6 6 12 12\"/>"};

    // Ikon inline: tanpa sprite <use>, tanpa dependensi jaringan.
    function icon(name, cls = '') {
      const body = ICON_BODIES[name] || '';
      return `<svg class="cv-ic ${cls}" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">${body}</svg>`;
    }

    // Semua teks dari pengguna (nama, catatan) harus di-escape sebelum masuk innerHTML.
    function escapeHtml(value) {
      return String(value ?? '').replace(/[&<>"']/g, ch => ({
        '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;'
      }[ch]));
    }

    function getZoneClasses(color) {
      const map = { amber: 'start', emerald: 'departure', indigo: 'vehicle', rose: 'arrival' };
      return { zone: map[color] || 'vehicle' };
    }

    // ==================== MOTION ====================
    const sleep = (ms) => new Promise(resolve => setTimeout(resolve, ms));

    // Pion "berjalan" dari petak lama ke petak baru (FLIP: rect lama → transform → 0).
    function pipRect(playerId) {
      const el = document.querySelector(`[data-pip-player="${playerId}"]`);
      return el ? el.getBoundingClientRect() : null;
    }

    function animatePipTravel(fromRect, playerId) {
      if (!fromRect || prefersReducedMotion()) return;
      const el = document.querySelector(`[data-pip-player="${playerId}"]`);
      if (!el || typeof el.animate !== 'function') return;
      const to = el.getBoundingClientRect();
      const dx = fromRect.left - to.left;
      const dy = fromRect.top - to.top;
      el.classList.add('cv-pip--travel');
      const travel = el.animate([
        { transform: `translate(${dx}px, ${dy}px) scale(1.12)` },
        { transform: `translate(${dx * 0.4}px, ${dy * 0.4 - 22}px) scale(1.05)`, offset: 0.55 },
        { transform: 'translate(0, 0) scale(1)' }
      ], { duration: 440, easing: 'cubic-bezier(0.16, 1, 0.3, 1)' });
      travel.onfinish = () => {
        el.classList.remove('cv-pip--travel');
        el.classList.add('cv-pip--land');
        setTimeout(() => el.classList.remove('cv-pip--land'), 440);
      };
    }

    function landTile(id) {
      const el = document.querySelector(`.cv-tile[data-tile-id="${id}"]`);
      if (!el) return;
      el.classList.remove('cv-tile--landed');
      void el.offsetWidth;
      el.classList.add('cv-tile--landed');
      setTimeout(() => el.classList.remove('cv-tile--landed'), 720);
    }

    // ==================== DADU ====================
    const DIE_FACES = {
      1: [[2, 2]],
      2: [[1, 1], [3, 3]],
      3: [[1, 1], [2, 2], [3, 3]],
      4: [[1, 1], [1, 3], [3, 1], [3, 3]],
      5: [[1, 1], [1, 3], [2, 2], [3, 1], [3, 3]],
      6: [[1, 1], [1, 3], [2, 1], [2, 3], [3, 1], [3, 3]]
    };

    function dieFaceHtml(value) {
      return (DIE_FACES[value] || DIE_FACES[1]).map(([row, col]) =>
        `<span class="cv-die__pip" style="grid-row:${row};grid-column:${col}"></span>`
      ).join('');
    }

    // Dadu besar di tengah layar: berputar acak dulu, lalu berhenti di angka hasil.
    // `steps` bisa lebih kecil dari angka dadu saat pion mentok di Stasiun 16.
    function showDiceRoll(value, steps = value) {
      const overlay = document.getElementById('diceOverlay');
      const die = document.getElementById('diceCube');
      const result = document.getElementById('diceResult');
      const reduced = prefersReducedMotion();

      die.classList.remove('cv-die--tumble', 'cv-die--landed');
      die.innerHTML = dieFaceHtml(1 + Math.floor(Math.random() * 6));
      result.textContent = '';
      result.classList.remove('cv-dice-result--in');
      overlay.classList.remove('hidden', 'cv-dice-overlay--out');
      void die.offsetWidth;
      die.classList.add('cv-die--tumble');
      playDiceShake(reduced ? 120 : 730);

      const spin = reduced ? null : setInterval(() => {
        die.innerHTML = dieFaceHtml(1 + Math.floor(Math.random() * 6));
      }, 85);

      return new Promise(resolve => {
        setTimeout(() => {
          if (spin) clearInterval(spin);
          die.classList.remove('cv-die--tumble');
          die.innerHTML = dieFaceHtml(value);
          void die.offsetWidth;
          die.classList.add('cv-die--landed');
          result.textContent = `+${steps} langkah`;
          result.classList.add('cv-dice-result--in');
          playDiceLand();
          setTimeout(() => {
            overlay.classList.add('cv-dice-overlay--out');
            setTimeout(() => {
              overlay.classList.add('hidden');
              overlay.classList.remove('cv-dice-overlay--out');
              resolve();
            }, 200);
          }, reduced ? 280 : 640);
        }, reduced ? 140 : 780);
      });
    }

    // Pion melangkah petak demi petak dengan lompatan kecil, seperti monopoli.
    async function hopPlayer(p, toTile) {
      const reduced = prefersReducedMotion();
      const dir = toTile >= p.tile ? 1 : -1;
      let step = 0;

      while (p.tile !== toTile) {
        const from = pipRect(p.id);
        p.tile += dir;
        state.selectedTileId = p.tile;
        renderBoard();
        renderPlayersStrip();

        const el = document.querySelector(`[data-pip-player="${p.id}"]`);
        if (!reduced && el && from && typeof el.animate === 'function') {
          const to = el.getBoundingClientRect();
          const dx = from.left - to.left;
          const dy = from.top - to.top;
          el.classList.add('cv-pip--hop');
          const hop = el.animate([
            { transform: `translate(${dx}px, ${dy}px) scale(1.06)` },
            { transform: `translate(${dx * 0.55}px, ${dy * 0.55 - 26}px) scale(1.14)`, offset: 0.45 },
            { transform: 'translate(0, -7px) scale(1.06)', offset: 0.82 },
            { transform: 'translate(0, 0) scale(1)' }
          ], { duration: 260, easing: 'cubic-bezier(0.33, 1, 0.68, 1)' });
          hop.onfinish = () => el.classList.remove('cv-pip--hop');
        }

        playStepSound(step);
        step += 1;
        await sleep(reduced ? 0 : 235);
      }
    }

    // ==================== RENDER FUNCTIONS ====================
    function renderAll() {
      renderTabs();
      renderTopControls();
      renderPlayersStrip();
      renderBoard();
      renderActiveCard();
      renderScalePanel();
      renderChangeEq();
      renderActionPlanFields();
      renderSessionLog();
      saveState();
    }

    function renderTabs() {
      const views = { board: 'viewBoard', tools: 'viewTools', guide: 'viewGuide' };
      const btns = { board: 'btnTabBoard', tools: 'btnTabTools', guide: 'btnTabGuide' };
      Object.keys(views).forEach(k => {
        document.getElementById(views[k]).classList.toggle('hidden', state.activeTab !== k);
        const b = document.getElementById(btns[k]);
        b.className = state.activeTab === k ? 'cv-tab cv-tab--active' : 'cv-tab';
      });
    }

    function renderTopControls() {
      document.getElementById('segmentSelect').value = state.segment;
      const isGuided = state.mode === 'guided';
      document.getElementById('modeBtnGuided').className = isGuided ? 'cv-seg cv-seg--active' : 'cv-seg';
      document.getElementById('modeBtnGroup').className = !isGuided ? 'cv-seg cv-seg--active' : 'cv-seg';

      // Navigasi manual tersedia di kedua mode sebagai koreksi posisi fasilitator.
      document.getElementById('btnRollDice').classList.toggle('hidden', isGuided);
      document.getElementById('btnNextTurn').classList.toggle('hidden', state.players.length <= 1);

      const curP = state.players[state.currentTurn] || state.players[0];
      document.getElementById('turnPlayerName').textContent = curP.name;
      document.getElementById('turnColorDot').style.backgroundColor = curP.color;
      // Pion di stasiun terakhir: dadu tidak bisa maju lagi, jadi tawarkan mulai sesi baru.
      document.getElementById('btnNewSession').classList.toggle('hidden', curP.tile < TILES.length);

      const btnCoach = document.getElementById('btnToggleCoach');
      btnCoach.setAttribute('aria-pressed', String(state.coachWhisper));
      document.getElementById('btnToggleSound').setAttribute('aria-pressed', String(state.soundEnabled));
      btnCoach.innerHTML = state.coachWhisper
        ? '<svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M2.062 12.348a1 1 0 0 1 0-.696 10.75 10.75 0 0 1 19.876 0 1 1 0 0 1 0 .696 10.75 10.75 0 0 1-19.876 0"/><circle cx="12" cy="12" r="3"/></svg> <span class="cv-btn__label">Whisper · ON</span>'
        : '<svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M10.733 5.076a10.744 10.744 0 0 1 11.205 6.575 1 1 0 0 1 0 .696 10.747 10.747 0 0 1-1.444 2.49"/><path d="M14.084 14.158a3 3 0 0 1-4.242-4.242"/><path d="M17.479 17.499a10.75 10.75 0 0 1-15.417-5.151 1 1 0 0 1 0-.696 10.75 10.75 0 0 1 4.446-5.143"/><path d="m2 2 20 20"/></svg> <span class="cv-btn__label">Whisper · OFF</span>';
      btnCoach.className = state.coachWhisper ? 'cv-btn cv-btn--whisper' : 'cv-btn cv-btn--quiet';

      document.getElementById('btnToggleSound').innerHTML = state.soundEnabled
        ? '<svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M11 4.702a.705.705 0 0 0-1.203-.498L6.413 7.587A1.4 1.4 0 0 1 5.416 8H3a1 1 0 0 0-1 1v6a1 1 0 0 0 1 1h2.416a1.4 1.4 0 0 1 .997.413l3.383 3.384A.705.705 0 0 0 11 19.298z"/><path d="M16 9a5 5 0 0 1 0 6"/><path d="M19.364 18.364a9 9 0 0 0 0-12.728"/></svg>'
        : '<svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M11 4.702a.705.705 0 0 0-1.203-.498L6.413 7.587A1.4 1.4 0 0 1 5.416 8H3a1 1 0 0 0-1 1v6a1 1 0 0 0 1 1h2.416a1.4 1.4 0 0 1 .997.413l3.383 3.384A.705.705 0 0 0 11 19.298z"/><line x1="22" x2="16" y1="9" y2="15"/><line x1="16" x2="22" y1="9" y2="15"/></svg>';
    }

    function renderPlayersStrip() {
      const container = document.getElementById('playersStrip');
      container.innerHTML = state.players.map((p, idx) => {
        const active = idx === state.currentTurn;
        return `
          <button type="button" data-select-player="${idx}" aria-pressed="${active}" class="cv-player ${active ? 'cv-player--active' : ''}">
            <span class="cv-player__dot" style="background:${p.color}"></span>
            <span>${escapeHtml(p.name)}</span>
            <span class="cv-player__tile">P${p.tile}</span>
          </button>
        `;
      }).join('');

      container.querySelectorAll('[data-select-player]').forEach(btn => {
        btn.addEventListener('click', () => {
          const idx = Number(btn.getAttribute('data-select-player'));
          state.currentTurn = idx;
          state.selectedTileId = state.players[idx].tile;
          state.activeDeckType = 'station';
          state.promptIndex = 0;
          playTone(440, 0.06);
          renderAll();
        });
      });
    }

    function renderDeckStates() {
      document.querySelectorAll('.deck-btn').forEach(btn => {
        btn.classList.toggle('cv-deck--active', btn.getAttribute('data-deck') === state.activeDeckType);
      });
    }

    let entranceDone = false;

    function renderBoard() {
      const grid = document.getElementById('boardGrid');
      // Entrance hanya sekali saat halaman dibuka, bukan tiap kali pion bergerak.
      const playEntrance = !entranceDone;
      entranceDone = true;
      // Winding serpentine order for 4x4 grid on desktop (rows 2 & 4 reversed visually via ordering)
      const order = [1, 2, 3, 4, 8, 7, 6, 5, 9, 10, 11, 12, 16, 15, 14, 13];
      grid.innerHTML = order.map((id, index) => {
        const t = TILES.find(x => x.id === id);
        const z = getZoneClasses(t.color);
        const isSelected = state.selectedTileId === t.id;
        const playersHere = state.players.filter(p => p.tile === t.id);

        return `
          <button type="button" data-tile-id="${t.id}" aria-current="${isSelected}" aria-label="Stasiun ${t.id}: ${escapeHtml(t.title)}" class="cv-tile cv-zone--${z.zone} ${isSelected ? 'cv-tile--active' : ''} ${playEntrance ? 'cv-tile--enter' : ''}" style="--enter-i:${index}">
            <div class="cv-tile__top">
              <span class="cv-tile__num">${t.id}</span>
              <span class="cv-tile__zone">${t.zone}</span>
            </div>
            <div class="cv-tile__title">${t.title}</div>
            <div class="cv-tile__players">
              ${playersHere.map(p => `
                <span title="${escapeHtml(p.name)}" data-pip-player="${p.id}" class="cv-pip" style="background:${p.color}">${escapeHtml(p.name.charAt(0).toUpperCase())}</span>
              `).join('')}
            </div>
          </button>
        `;
      }).join('');

      grid.querySelectorAll('[data-tile-id]').forEach(btn => {
        btn.addEventListener('click', () => {
          const id = Number(btn.getAttribute('data-tile-id'));
          const p = state.players[state.currentTurn];
          const from = state.mode === 'guided' ? pipRect(p.id) : null;
          state.selectedTileId = id;
          state.activeDeckType = 'station';
          state.promptIndex = 0;
          // In guided mode, clicking a tile also moves current player smoothly if desired
          if (state.mode === 'guided') {
            p.tile = id;
            if (id === 16) triggerArrivalCelebration();
          }
          playTone(520, 0.06);
          renderAll();
          animatePipTravel(from, p.id);
        });
      });
    }

    let lastStationId = null;

    function renderActiveCard() {
      const tile = TILES.find(t => t.id === state.selectedTileId) || TILES[0];
      const seg = SEGMENTS[state.segment];
      renderDeckStates();

      // Ganti stasiun: isi kartu masuk lagi dari bawah, bukan berkedip instan.
      if (lastStationId !== null && lastStationId !== tile.id) {
        const body = document.querySelector('#activeCardPanel .cv-station__body');
        if (body) {
          body.classList.remove('cv-station__body--swap');
          void body.offsetWidth;
          body.classList.add('cv-station__body--swap');
        }
      }
      lastStationId = tile.id;
      const z = getZoneClasses(tile.color);

      // Warna kartu aktif mengikuti zona papan dan dek yang sedang dibuka.
      const panel = document.getElementById('activeCardPanel');
      panel.classList.remove('cv-zone--start', 'cv-zone--departure', 'cv-zone--vehicle', 'cv-zone--arrival');
      panel.classList.add(`cv-zone--${z.zone}`);
      panel.dataset.deck = state.activeDeckType;

      const header = document.getElementById('cardHeader');
      header.className = `cv-station__head cv-zone--${z.zone}`;
      document.getElementById('cardZoneBadge').textContent = tile.zoneLabel;
      document.getElementById('cardTitle').textContent = `${tile.id}. ${tile.title}`;
      document.getElementById('cardSubtitle').textContent = tile.subtitle;

      let deckCards = tile.cards;
      let deckLabel = `KARTU STASIUN #${tile.id}`;
      let techTag = tile.tech;
      let whisperText = tile.whisper;

      if (state.activeDeckType === 'segment') {
        deckCards = seg.cards;
        deckLabel = `KARTU SEGMEN • ${seg.name.toUpperCase()}`;
        techTag = seg.name;
        whisperText = seg.lens;
      } else if (state.activeDeckType === 'case') {
        deckCards = SEGMENT_CASES[state.segment] || SEGMENT_CASES.business;
        deckLabel = `STUDI KASUS • ${seg.name.toUpperCase()}`;
        techTag = 'Case Study & Roleplay (NCA)';
        whisperText = 'Gunakan kasus ini untuk memicu refleksi cepat di Group Coaching atau simulasi 1-on-1. Minta Coachee menjawab dari sudut pandang nyata, lalu perdalam dengan PRO Model atau Perceptual Position.';
      } else if (POWER_DECKS[state.activeDeckType]) {
        const pd = POWER_DECKS[state.activeDeckType];
        deckCards = pd.cards;
        deckLabel = pd.label;
        techTag = pd.tech;
        whisperText = pd.whisper;
      }

      const idx = state.promptIndex % deckCards.length;
      state.promptIndex = idx;
      const card = deckCards[idx];

      document.getElementById('promptDeckLabel').textContent = deckLabel;
      document.getElementById('promptCounter').textContent = `${idx + 1} / ${deckCards.length}`;
      document.getElementById('promptQuestion').textContent = card.q;
      document.getElementById('promptFollowup').textContent = `Tindak lanjut: ${card.f}`;

      document.getElementById('segmentLensName').textContent = seg.name;
      document.getElementById('segmentLensText').textContent = seg.lens;

      const whisperBox = document.getElementById('coachWhisperBox');
      whisperBox.classList.toggle('hidden', !state.coachWhisper);
      document.getElementById('coachTechTag').textContent = techTag;
      document.getElementById('coachWhisperText').textContent = whisperText;
    }

    function renderScalePanel() {
      const p = state.players[state.currentTurn] || state.players[0];
      document.getElementById('scalePlayerLabel').textContent = p.name;
      document.getElementById('scaleStartInput').value = p.scaleStart;
      document.getElementById('scaleCurrentVal').textContent = p.scaleCurrent;
      document.getElementById('scaleCurrentSlider').value = p.scaleCurrent;
      document.getElementById('scaleTargetInput').value = p.scaleTarget;
      const delta = p.scaleCurrent - p.scaleStart;
      const badge = document.getElementById('scaleDeltaBadge');
      badge.textContent = `Delta: ${delta >= 0 ? '+' : ''}${delta}`;
      badge.className = delta > 0
        ? 'cv-delta cv-delta--up'
        : delta < 0
          ? 'cv-delta cv-delta--down'
          : 'cv-delta cv-delta--flat';
    }

    function renderChangeEq() {
      const { d, v, f, r } = state.changeEq;
      document.getElementById('sliderD').value = d;
      document.getElementById('sliderV').value = v;
      document.getElementById('sliderF').value = f;
      document.getElementById('sliderR').value = r;
      document.getElementById('valD').textContent = d;
      document.getElementById('valV').textContent = v;
      document.getElementById('valF').textContent = f;
      const rScore = r * 30;
      const dvf = d * v * f;
      document.getElementById('valR').textContent = `${r} (Skor: ${rScore})`;
      document.getElementById('scoreDVF').textContent = dvf;
      document.getElementById('scoreR').textContent = rScore;
      const badge = document.getElementById('changeStatusBadge');
      if (dvf > rScore) {
        badge.textContent = 'SIAP BERUBAH (D×V×F > R)';
        badge.className = 'cv-badge cv-badge--ok';
      } else {
        badge.textContent = 'RESISTENSI TINGGI — KUATKAN D/V/F';
        badge.className = 'cv-badge cv-badge--warn';
      }
    }

    function renderActionPlanFields() {
      const plan = currentPlayer().actionPlan;
      document.getElementById('inputLimiting').value = plan.limiting;
      document.getElementById('inputEmpowering').value = plan.empowering;
      document.getElementById('inputOutcome').value = plan.outcome;
      document.getElementById('inputActionPlan').value = plan.steps;
      document.getElementById('inputCelebration').value = plan.celebration;
    }

    function renderSessionLog() {
      const box = document.getElementById('sessionLogList');
      if (state.notes.length === 0) {
        box.innerHTML = '<p class="cv-log__empty">Belum ada catatan. Simpan insight dari panel kartu di tab Papan & Kartu.</p>';
        return;
      }
      box.innerHTML = state.notes.map((n, i) => `
        <div class="cv-log__row">
          <div>
            <p class="cv-log__meta">${escapeHtml(n.player)} · <span class="cv-log__station">${escapeHtml(n.station)}</span></p>
            <p class="cv-log__text">${escapeHtml(n.text)}</p>
          </div>
          <button type="button" data-del-note="${i}" class="cv-iconbtn" aria-label="Hapus catatan" title="Hapus catatan">
            <svg class="cv-ic" aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M10 11v6"/><path d="M14 11v6"/><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6"/><path d="M3 6h18"/><path d="M8 6V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"/></svg>
          </button>
        </div>
      `).join('');
      box.querySelectorAll('[data-del-note]').forEach(btn => {
        btn.addEventListener('click', () => {
          state.notes.splice(Number(btn.getAttribute('data-del-note')), 1);
          renderSessionLog();
              saveState();
        });
      });
    }

    function triggerArrivalCelebration() {
      playCelebrationSound();
      showToast('Selamat! Coachee tiba di Stasiun 16: Arrival & Perayaan Kesuksesan!');
      const panel = document.getElementById('activeCardPanel');
      if (panel) {
        panel.classList.remove('cv-celebrate');
        void panel.offsetWidth;
        panel.classList.add('cv-celebrate');
        setTimeout(() => panel.classList.remove('cv-celebrate'), 1200);
      }
    }

    // ==================== INTERACTIONS ====================
    document.getElementById('btnTabBoard').addEventListener('click', () => { state.activeTab = 'board'; renderAll(); });
    document.getElementById('btnTabTools').addEventListener('click', () => { state.activeTab = 'tools'; renderAll(); });
    document.getElementById('btnTabGuide').addEventListener('click', () => { state.activeTab = 'guide'; renderAll(); });

    document.getElementById('segmentSelect').addEventListener('change', (e) => {
      state.segment = e.target.value;
      playTone(587, 0.07);
      showToast(`Segmen diubah ke ${SEGMENTS[state.segment].name}`);
      renderAll();
    });

    document.getElementById('modeBtnGuided').addEventListener('click', () => {
      state.mode = 'guided';
      playTone(493, 0.06);
      renderAll();
    });

    document.getElementById('modeBtnGroup').addEventListener('click', () => {
      state.mode = 'group';
      playTone(554, 0.06);
      renderAll();
    });

    document.getElementById('btnToggleCoach').addEventListener('click', () => {
      state.coachWhisper = !state.coachWhisper;
      playTone(state.coachWhisper ? 620 : 380, 0.06);
      renderAll();
    });

    document.getElementById('btnToggleSound').addEventListener('click', () => {
      state.soundEnabled = !state.soundEnabled;
      renderAll();
      if (state.soundEnabled) playTone(660, 0.08);
    });

    document.getElementById('btnNextStep').addEventListener('click', () => {
      const p = state.players[state.currentTurn];
      if (p.tile < 16) {
        const from = pipRect(p.id);
        p.tile += 1;
        state.selectedTileId = p.tile;
        state.activeDeckType = 'station';
        state.promptIndex = 0;
        playTone(540, 0.08);
        if (p.tile === 16) triggerArrivalCelebration();
        renderAll();
        animatePipTravel(from, p.id);
        landTile(p.tile);
      } else {
        showToast('Sudah di Stasiun 16 (Arrival) — sesi selesai. Klik "Sesi Baru" untuk mengulang.');
      }
    });

    document.getElementById('btnPrevStep').addEventListener('click', () => {
      const p = state.players[state.currentTurn];
      if (p.tile > 1) {
        const from = pipRect(p.id);
        p.tile -= 1;
        state.selectedTileId = p.tile;
        state.activeDeckType = 'station';
        state.promptIndex = 0;
        playTone(390, 0.07);
        renderAll();
        animatePipTravel(from, p.id);
        landTile(p.tile);
      }
    });

    let isRolling = false;

    document.getElementById('btnRollDice').addEventListener('click', async () => {
      if (isRolling) return;
      const btn = document.getElementById('btnRollDice');
      const p = state.players[state.currentTurn];
      if (p.tile >= TILES.length) {
        showToast('Pion sudah di Stasiun 16 (Arrival) — sesi selesai. Klik "Sesi Baru" untuk mengulang.');
        return;
      }

      isRolling = true;
      btn.disabled = true;
      playTone(320, 0.06, 'square', 0.05);
      setTimeout(() => playTone(480, 0.06, 'square', 0.05), 110);

      const roll = Math.floor(Math.random() * 3) + 1; // 1–3 steps so players experience all 4 zones
      const fromTile = p.tile;
      const nextTile = Math.min(TILES.length, p.tile + roll);
      await showDiceRoll(roll, nextTile - fromTile);

      state.activeDeckType = 'station';
      state.promptIndex = 0;
      await hopPlayer(p, nextTile);

      state.selectedTileId = nextTile;
      playTone(660, 0.1, 'triangle', 0.09);
      showToast(`${p.name} melempar dadu: +${nextTile - fromTile} langkah → Stasiun ${nextTile}`);
      if (nextTile === TILES.length) triggerArrivalCelebration();
      renderAll();
      landTile(nextTile);

      btn.disabled = false;
      isRolling = false;
    });

    document.getElementById('btnNextTurn').addEventListener('click', () => {
      state.currentTurn = (state.currentTurn + 1) % state.players.length;
      state.selectedTileId = state.players[state.currentTurn].tile;
      state.activeDeckType = 'station';
      state.promptIndex = 0;
      playTone(500, 0.07);
      showToast(`Sekarang giliran ${state.players[state.currentTurn].name}`);
      renderAll();
    });

    document.getElementById('btnDrawStationCard').addEventListener('click', () => {
      state.promptIndex += 1;
      playTone(580, 0.06);
      const box = document.getElementById('promptCardBox');
      box.classList.remove('cv-animate-pop');
      void box.offsetWidth;
      box.classList.add('cv-animate-pop');
      renderActiveCard();
      saveState();
    });

    document.querySelectorAll('.deck-btn').forEach(btn => {
      btn.addEventListener('click', () => {
        const deck = btn.getAttribute('data-deck');
        if (state.activeDeckType === deck) {
          state.promptIndex += 1;
        } else {
          state.activeDeckType = deck;
          state.promptIndex = 0;
        }
        playTone(620, 0.08, 'triangle');
        const box = document.getElementById('promptCardBox');
        box.classList.remove('cv-animate-pop');
        void box.offsetWidth;
        box.classList.add('cv-animate-pop');
        renderActiveCard();
        saveState();
      });
    });

    document.getElementById('btnSaveNote').addEventListener('click', () => {
      const input = document.getElementById('quickNoteInput');
      const val = input.value.trim();
      if (!val) {
        showToast('Tulis catatan insight terlebih dahulu.');
        return;
      }
      const p = currentPlayer();
      const t = TILES.find(x => x.id === state.selectedTileId);
      state.notes.unshift({ player: p.name, station: `${t.id}. ${t.title}`, text: val.slice(0, MAX_TEXT) });
      state.notes = state.notes.slice(0, 200);
      input.value = '';
      playTone(720, 0.08);
      showToast('Insight tersimpan di Log Sesi!');
      renderSessionLog();
      saveState();
    });

    // Scale inputs
    document.getElementById('scaleCurrentSlider').addEventListener('input', (e) => {
      currentPlayer().scaleCurrent = clampInt(e.target.value, 0, 10, 0);
      renderScalePanel();
      saveState();
    });
    document.getElementById('scaleStartInput').addEventListener('change', (e) => {
      const p = currentPlayer();
      p.scaleStart = clampInt(e.target.value, 0, 10, 0);
      // Titik awal tidak boleh di atas posisi saat ini (delta jadi menyesatkan).
      if (p.scaleCurrent < p.scaleStart) p.scaleCurrent = p.scaleStart;
      renderScalePanel();
      saveState();
    });
    document.getElementById('scaleTargetInput').addEventListener('change', (e) => {
      currentPlayer().scaleTarget = clampInt(e.target.value, 0, 10, 0);
      renderScalePanel();
      saveState();
    });

    // Change Equation sliders
    ['D', 'V', 'F', 'R'].forEach(key => {
      document.getElementById('slider' + key).addEventListener('input', (e) => {
        state.changeEq[key.toLowerCase()] = Number(e.target.value);
        renderChangeEq();
        saveState();
      });
    });

    // Action Plan bindings
    const apMap = {
      inputLimiting: 'limiting',
      inputEmpowering: 'empowering',
      inputOutcome: 'outcome',
      inputActionPlan: 'steps',
      inputCelebration: 'celebration'
    };
    Object.keys(apMap).forEach(elId => {
      document.getElementById(elId).addEventListener('input', (e) => {
        currentPlayer().actionPlan[apMap[elId]] = e.target.value.slice(0, MAX_TEXT);
        saveState();
      });
    });

    document.getElementById('btnClearLog').addEventListener('click', () => {
      state.notes = [];
      renderSessionLog();
      saveState();
      showToast('Log catatan sesi dibersihkan.');
    });

    // Setup Modal
    function renderSetupNames(count) {
      const wrap = document.getElementById('playerNamesContainer');
      let html = '';
      for (let i = 0; i < count; i++) {
        const existing = state.players[i] ? state.players[i].name : `Coachee ${i + 1}`;
        html += `
          <div class="cv-setup-row">
            <span class="cv-setup-row__dot" style="background:${PLAYER_COLORS[i]}"></span>
            <input type="text" data-pname="${i}" maxlength="40" value="${escapeHtml(existing)}" class="cv-input" placeholder="Nama Peserta ${i + 1}" />
          </div>
        `;
      }
      wrap.innerHTML = html;
    }

    document.getElementById('btnOpenSetup').addEventListener('click', () => {
      document.getElementById('playerCountSelect').value = String(state.players.length);
      renderSetupNames(state.players.length);
      document.getElementById('setupModal').classList.remove('hidden');
    });
    document.getElementById('btnCloseSetup').addEventListener('click', () => {
      document.getElementById('setupModal').classList.add('hidden');
    });
    document.getElementById('playerCountSelect').addEventListener('change', (e) => {
      renderSetupNames(Number(e.target.value));
    });
    document.getElementById('btnApplySetup').addEventListener('click', () => {
      const count = Number(document.getElementById('playerCountSelect').value);
      const inputs = document.querySelectorAll('[data-pname]');
      const newPlayers = [];
      for (let i = 0; i < count; i++) {
        const old = state.players[i];
        const nm = (inputs[i] && inputs[i].value.trim()) ? inputs[i].value.trim() : `Coachee ${i + 1}`;
        newPlayers.push(createPlayer(i, nm, old));
      }
      state.players = newPlayers;
      state.currentTurn = 0;
      state.selectedTileId = newPlayers[0].tile;
      if (count > 1) state.mode = 'group';
      document.getElementById('setupModal').classList.add('hidden');
      playTone(600, 0.09);
      showToast(`Sesi siap dengan ${count} peserta!`);
      renderAll();
    });

    function resetPositions() {
      state.players.forEach(p => { p.tile = 1; p.scaleCurrent = p.scaleStart; });
      state.currentTurn = 0;
      state.selectedTileId = 1;
      state.activeDeckType = 'station';
      state.promptIndex = 0;
      renderAll();
    }

    document.getElementById('btnResetGame').addEventListener('click', () => {
      document.getElementById('setupModal').classList.add('hidden');
      resetPositions();
      showToast('Posisi pion direset ke Stasiun 1.');
    });

    document.getElementById('btnNewSession').addEventListener('click', () => {
      resetPositions();
      playTone(600, 0.09);
      showToast('Sesi baru dimulai dari Stasiun 1.');
    });

    // Export Summary Modal
    document.getElementById('btnExportModal').addEventListener('click', () => {
      const segName = SEGMENTS[state.segment].name;
      const planLines = (p) => [
        `• ${p.name}`,
        `  Outcome           : ${p.actionPlan.outcome || '-'}`,
        `  Limiting Belief   : ${p.actionPlan.limiting || '-'}`,
        `  Empowering Belief : ${p.actionPlan.empowering || '-'}`,
        `  Langkah SMART     : ${p.actionPlan.steps || '-'}`,
        `  Perayaan Sukses   : ${p.actionPlan.celebration || '-'}`,
        ''
      ];
      const lines = [
        '========================================',
        'RINGKASAN SESI — THE COACH VEHICLE (NLP)',
        '========================================',
        `Tanggal : ${new Date().toLocaleString('id-ID', { dateStyle: 'long', timeStyle: 'short' })}`,
        `Segmen  : ${segName}`,
        `Mode    : ${state.mode === 'guided' ? '1-on-1 Guided' : 'Group Coaching'}`,
        '',
        '--- PROGRES PESERTA (SKALA 0–10) ---',
        ...state.players.map(p => `- ${p.name}: Stasiun ${p.tile}/${TILES.length} | Awal: ${p.scaleStart} -> Kini: ${p.scaleCurrent} (Target: ${p.scaleTarget}, Delta: ${p.scaleCurrent - p.scaleStart >= 0 ? '+' : ''}${p.scaleCurrent - p.scaleStart})`),
        '',
        '--- ACTION PLAN (FORM 5 & 11) ---',
        ...state.players.flatMap(planLines),
        '--- LOG INSIGHT PERJALANAN ---',
        ...(state.notes.length ? state.notes.map(n => `[${n.player} | ${n.station}] ${n.text}`) : ['- Belum ada catatan.'])
      ];
      document.getElementById('exportTextArea').value = lines.join('\n');
      document.getElementById('exportModal').classList.remove('hidden');
    });
    document.getElementById('btnCloseExport').addEventListener('click', () => {
      document.getElementById('exportModal').classList.add('hidden');
    });
    document.getElementById('btnCopySummary').addEventListener('click', () => {
      const ta = document.getElementById('exportTextArea');
      if (navigator.clipboard && navigator.clipboard.writeText) {
        navigator.clipboard.writeText(ta.value).then(() => showToast('Ringkasan sesi disalin ke clipboard!')).catch(() => {
          ta.select();
          document.execCommand('copy');
          showToast('Ringkasan sesi disalin!');
        });
      } else {
        ta.select();
        document.execCommand('copy');
        showToast('Ringkasan sesi disalin!');
      }
    });

    // Init: render papan segera setelah markup ada. Jangan menunggu event
    // `load`, karena `load` ikut menunggu Lucide/confetti dari CDN dan bisa
    // membuat halaman tampak kosong saat jaringan lambat.
    loadState();
    renderAll();

    // Ikon menyusul saat Lucide selesai dimuat; tidak memblokir papan.
    window.addEventListener('load', () => {
    });
  </script>
</body>
</html>