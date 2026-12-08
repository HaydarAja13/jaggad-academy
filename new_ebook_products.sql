-- =====================================================================
-- Import 7 produk ebook baru — JAGGAD Academy
-- Target: database `jaggadac_main`, tabel `products` (phpMyAdmin)
--
-- Sumber isi: pembacaan utuh ketujuh PDF di folder new-ebook/
--   (10 bab + workbook + bonus tiap buku), bukan hanya daftar isi.
--
-- Sifat file ini:
--   * IDEMPOTENT  -> aman dijalankan berulang. Tiap produk hanya masuk
--                    jika `slug`-nya belum ada (INSERT ... WHERE NOT EXISTS).
--   * TIDAK menyentuh data lama (tanpa UPDATE / DELETE / ALTER / DROP).
--   * Kolom `image` = NULL  -> cover menyusul, upload lewat admin panel.
--   * `materials[0].link` = "" -> materi tampil non-aktif di halaman
--                              learning sampai link Google Drive diisi.
--   * Harga: 99.000 (coret 349.000) untuk 6 ebook,
--            50.000 (coret 249.000) khusus novel.
--   * Badge: NEW. featured: 0. status: published. kategori: 1 (Ebook).
-- =====================================================================

START TRANSACTION;

-- ---------------------------------------------------------------------
-- 1. Why Am I Like This? — 83 halaman
--    THE AWARE SELF: Notice → Understand → Accept → Reframe → Choose → Act
-- ---------------------------------------------------------------------
INSERT INTO `products` (
  `name`, `slug`, `previous_slugs`, `category_id`, `price`, `rating`, `total_ratings`,
  `normal_price`, `sold_count`, `image`, `badge`, `status`, `featured`,
  `short_description`, `description`, `benefits`, `materials`,
  `created_at`, `updated_at`, `start_at`, `end_at`, `location`,
  `landing_blocks`, `landing_faq`, `countdown_hours`, `landing_quota_text`,
  `sales_content`, `pricing_type`
)
SELECT
  'E-BOOK Self Awareness : Why Am I Like This?',
  'e-book-self-awareness-why-am-i-like-this',
  NULL, 1, 99000.00, 0.0, 0, 349000.00, 0, NULL, 'NEW', 'published', 0,
  '<b>Why Am I Like This?: Memahami Pola Dirimu Sebelum Sibuk Mengubah Dirimu</b><p><br></p><p>Ebook 83 halaman yang membedah akar pola diri — pengalaman, keyakinan, emosi, dan bahasa batin — lewat kerangka THE AWARE SELF (Notice, Understand, Accept, Reframe, Choose, Act). Lengkap 10 bab, 10 lembar kerja, 4 bonus, dan master self-awareness toolkit.</p>',
  '<p>Hampir semua buku pengembangan diri langsung menyodorkan daftar hal yang harus diperbaiki besok pagi: bangun jam lima, pasang target besar, hentikan kebiasaan buruk. Semangat menyala di minggu pertama, lalu di minggu ketiga kita kembali ke pola lama dan diam-diam mulai membenci diri sendiri.</p><p><br></p><p>Bukan karena malas atau kurang niat. Kita gagal berubah karena mencoba memotong daun tanpa pernah melihat akarnya. Why Am I Like This? adalah ruang jeda yang tenang untuk membedah cara kerja pikiran, emosi, keyakinan, dan kebiasaan — sebelum kamu buru-buru menuntut diri menjadi orang lain.</p><p><br></p><p>Ditulis oleh Bayu Setya Budi, S.S (Mas Bay), Trainer, Coach, dan Hypnotherapist, Founder Jaggad Academy, lulusan S1 Ilmu Sejarah dan Prapascasarjana Magister Psikologi UGM, yang mendampingi korporasi hingga Brimob Polda Jawa Tengah sejak 2012.</p><p><br></p><p>Buku ini memakai kerangka THE AWARE SELF: Notice → Understand → Accept → Reframe → Choose → Act, dan dibagi dalam 10 bab:</p><p></p><ul><li>Bab 1 — membedakan empat lapisan diri (keadaan, perilaku, kebiasaan, identitas) agar kamu berhenti menyamakan kesalahan kecil dengan cacat permanen</li><li>Bab 2 — memisahkan fakta sejarah hidup dari makna yang kamu tempelkan padanya, lewat Life Event &amp; Meaning Timeline</li><li>Bab 3 — mengaudit keyakinan bawah sadar di empat wilayah: diri sendiri, uang, cinta, dan keberhasilan</li><li>Bab 4 — mengenali lima pola reaksi autopilot (menghindar, menyerang, diam membeku, people pleasing, menarik diri) dan membangun jeda sadar</li><li>Bab 5 — membedakan empat suara internal (kritis, takut, perfeksionis, realistis) dan melatih teknik Catch → Challenge → Change</li><li>Bab 6 — membedakan comfort zone dan familiar zone, serta membongkar reward tersembunyi di balik self-sabotage</li><li>Bab 7 — menguji tafsir dengan tiga perspektif: diri sendiri, orang lain, dan pengamat netral</li><li>Bab 8 — berlatih acceptance tanpa pasrah, dan memisahkan responsibility dari blame</li><li>Bab 9 — menulis ulang pola lewat eksperimen mikro, mental rehearsal, dan pengumpulan bukti baru</li><li>Bab 10 — menyusun Personal Operating Principles, ritual refleksi 15 menit, dan My Personal User Manual</li></ul><p></p><p><br></p><p>Setiap bab ditutup cerita nyata (Raka dan ilusi kemalasan, Nadya yang tak pernah meminta tolong, Dimas yang selalu menolak promosi) dan dihubungkan ke lembar kerja WS-01 sampai WS-10.</p><p><br></p><p>Bonus di dalamnya: 30 Pertanyaan Self-Awareness Mendalam, template Personal User Manual, 30-Day Self-Awareness Journal, Pattern Tracker 4 pekan, serta Toolkit 1–4 berisi 20 Reframing, Protokol 90 Detik, ritual kesadaran, dan glosarium.</p><p><br></p><p><b>Kamu tidak perlu menjadi orang lain. Kamu perlu memahami siapa yang selama ini mengambil keputusan di dalam dirimu.</b></p>',
  '["Kamu tahu bedanya keadaan, perilaku, kebiasaan, dan identitas sehingga berhenti menghukum diri berlebihan","Kamu bisa memisahkan fakta sejarah hidupmu dari cerita yang selama ini kamu anggap takdir","Kamu menemukan keyakinan bawah sadar yang membatasi karier, uang, dan relasimu","Kamu mengenali lima pola reaksi autopilot dan bisa membangun jeda sebelum bereaksi","Kamu mampu menantang self-talk absolut dengan teknik Catch - Challenge - Change","Kamu paham reward tersembunyi yang membuat pola menyakitkan tetap bertahan","Kamu bisa menguji tafsir dengan tiga perspektif sebelum mengambil keputusan besar","Kamu berlatih menerima kenyataan tanpa pasrah dan tanpa menyalahkan diri","Kamu punya eksperimen mikro 30 hari yang terukur, bukan resolusi besar yang mudah runtuh","Kamu punya Personal Operating Principles dan ritual refleksi mingguan sebagai kompas jangka panjang"]',
  '[{"title":"EBOOK Self Awareness : Why Am I Like This?","duration":"83 Halaman","link":""}]',
  UTC_TIMESTAMP(), UTC_TIMESTAMP(), NULL, NULL, NULL,
  '[]', NULL, NULL, NULL, NULL, 'fixed'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `slug` = 'e-book-self-awareness-why-am-i-like-this');

-- ---------------------------------------------------------------------
-- 2. The Inner Dialogue — 94 halaman
--    THE INNER DIALOGUE METHOD: Notice → Name → Question → Reframe → Rehearse → Respond
-- ---------------------------------------------------------------------
INSERT INTO `products` (
  `name`, `slug`, `previous_slugs`, `category_id`, `price`, `rating`, `total_ratings`,
  `normal_price`, `sold_count`, `image`, `badge`, `status`, `featured`,
  `short_description`, `description`, `benefits`, `materials`,
  `created_at`, `updated_at`, `start_at`, `end_at`, `location`,
  `landing_blocks`, `landing_faq`, `countdown_hours`, `landing_quota_text`,
  `sales_content`, `pricing_type`
)
SELECT
  'E-BOOK Self Talk : The Inner Dialogue',
  'e-book-self-talk-the-inner-dialogue',
  NULL, 1, 99000.00, 0.0, 0, 349000.00, 0, NULL, 'NEW', 'published', 0,
  '<b>The Inner Dialogue: Cara Mengubah Percakapan di Kepala yang Diam-Diam Mengubah Hidupmu</b><p><br></p><p>Ebook 94 halaman untuk mengubah narator di kepala dari hakim yang kejam menjadi Inner Coach. 10 bab, 10 lembar kerja, 100 reframe prompts, jurnal 30 hari, 6 skrip pre-performance, dan Inner Coach Card.</p>',
  '<p>Ada satu percakapan yang berjalan sepanjang hari di dalam kepalamu. Komentar orang lain mungkin hanya berlangsung tiga puluh detik, tetapi gemanya bisa bertahan berbulan-bulan — dan percakapan itulah yang diam-diam menentukan cara kamu melihat diri, mengambil keputusan, serta merespons kegagalan.</p><p><br></p><p>The Inner Dialogue membedah percakapan batin itu secara sistematis. Bukan dengan menyuruhmu berpikir positif, tetapi dengan melatih bahasa internal yang jujur, akurat, dan tetap memberdayakan.</p><p><br></p><p>Ditulis oleh Bayu Setya Budi, S.S (Mas Bay), Trainer, Coach, dan Hypnotherapist, Founder Jaggad Academy. Setiap bab dibuka dengan cerita nyata di ruang kerja dan ruang keluarga, lalu ditutup latihan yang bisa langsung dipraktikkan.</p><p><br></p><p>Kerangka THE INNER DIALOGUE METHOD: Notice → Name → Question → Reframe → Rehearse → Respond. Isi 10 babnya:</p><p></p><ul><li>Bab 1 — membedakan empat sinyal batin: fakta, emosi, self-talk, dan intuisi, lewat 24-Hour Inner Dialogue Catcher</li><li>Bab 2 — mengenali inner critic, tiga pola tuntutan mustahil, dan trik memberinya nama agar kuasanya berkurang</li><li>Bab 3 — membongkar empat distorsi bahasa: always/never thinking, pelabelan identitas, catastrophizing, dan mind reading</li><li>Bab 4 — memisahkan Fact, Story, dan Possibility dengan empat pertanyaan penguji pikiran</li><li>Bab 5 — tiga jenis reframing (meaning, context, outcome) tanpa menyangkal rasa sakit</li><li>Bab 6 — menghentikan rumination lewat The Replay Reset empat langkah untuk menutup unfinished loop</li><li>Bab 7 — mental rehearsal 90 detik, future pacing, dan skrip pra-tampil untuk presentasi, wawancara, dan pitching</li><li>Bab 8 — Post-Failure Debrief: mengubah kegagalan menjadi data dan menyusun recovery narrative tanpa shame spiral</li><li>Bab 9 — membangun Inner Coach: jujur, tenang, spesifik pada perilaku, dan berorientasi aksi</li><li>Bab 10 — menyusun Personal Language Principles, manifesto, dan ritual 5 menit sehari (2 menit pagi, 3 menit malam)</li></ul><p></p><p><br></p><p>Bonus produk: 100 Reframe Prompts (5 kategori), 30-Day Self-Talk Journal dengan 6 stage review, 6 Pre-Performance Scripts siap baca, dan Inner Coach Card satu halaman untuk disimpan di ponsel.</p><p><br></p><p>Master toolkit-nya berisi kamus 30 terjemahan self-talk absolut ke akurat, peta 6 profil inner critic beserta kalimat penjinaknya, 6 studi kasus mendalam, ritual refleksi mingguan, audit 4 area hidup, habit tracker 28 hari, dan glosarium.</p><p><br></p><p><b>Kamu tidak selalu bisa memilih suara bising dari luar, tetapi kamu selalu berkuasa memilih suara mana yang memegang mikrofon di dalam kepalamu.</b></p>',
  '["Kamu bisa membedakan fakta, emosi, self-talk, dan intuisi saat kepalamu ramai","Kamu mengenali inner critic dan punya cara menamainya agar tidak lagi terasa seperti kebenaran mutlak","Kamu mampu menerjemahkan kalimat absolut menjadi kalimat akurat yang menenangkan","Kamu tidak lagi tenggelam dalam asumsi karena bisa memisahkan Fact, Story, dan Possibility","Kamu bisa reframing tanpa berpura-pura positif atau menyangkal rasa sakit","Kamu punya cara menutup kenangan yang terus diputar ulang sampai larut malam","Kamu siap menghadapi presentasi, wawancara, dan percakapan sulit dengan skrip pribadi","Kamu bisa pulih cepat setelah gagal tanpa jatuh ke shame spiral","Kamu punya Inner Coach yang menantang sekaligus mendukung, bukan hakim yang menghukum","Kamu punya 100 reframe prompts dan ritual 5 menit harian untuk menjaga bahasa batin"]',
  '[{"title":"EBOOK Self Talk : The Inner Dialogue","duration":"94 Halaman","link":""}]',
  UTC_TIMESTAMP(), UTC_TIMESTAMP(), NULL, NULL, NULL,
  '[]', NULL, NULL, NULL, NULL, 'fixed'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `slug` = 'e-book-self-talk-the-inner-dialogue');

-- ---------------------------------------------------------------------
-- 3. Reset Your Pattern — 94 halaman
--    RESET LOOP: Trigger → Interpretation → Urge → Action → Reward → Pattern → Reset
-- ---------------------------------------------------------------------
INSERT INTO `products` (
  `name`, `slug`, `previous_slugs`, `category_id`, `price`, `rating`, `total_ratings`,
  `normal_price`, `sold_count`, `image`, `badge`, `status`, `featured`,
  `short_description`, `description`, `benefits`, `materials`,
  `created_at`, `updated_at`, `start_at`, `end_at`, `location`,
  `landing_blocks`, `landing_faq`, `countdown_hours`, `landing_quota_text`,
  `sales_content`, `pricing_type`
)
SELECT
  'E-BOOK Behavioral Pattern : Reset Your Pattern',
  'e-book-behavioral-pattern-reset-your-pattern',
  NULL, 1, 99000.00, 0.0, 0, 349000.00, 0, NULL, 'NEW', 'published', 0,
  '<b>Reset Your Pattern: Kenapa Kamu Selalu Mengulang Kesalahan yang Sama?</b><p><br></p><p>Ebook 94 halaman tentang behavioral pattern dan anti-self-sabotage. 10 bab, 10 lembar kerja, pattern audit 20 pertanyaan, 30-Day Reset Tracker, if-then plan, trigger map, dan relapse sheet.</p>',
  '<p>Situasi berganti, tempat berubah, orang-orangnya baru. Tetapi hasil akhirnya terasa seperti pemutaran ulang film lama.</p><p><br></p><p>Menunda lagi. Menghindar lagi. Terlibat konflik yang sama lagi. Kamu tahu apa yang seharusnya dilakukan, tetapi selalu kalah di menit-menit krusial — dan kemudian menyimpulkan bahwa dirimu memang lemah.</p><p><br></p><p>Reset Your Pattern tidak berhenti pada nasihat “lebih disiplin”. Buku ini membedah struktur pola berulang lewat kerangka RESET LOOP: Trigger → Interpretation → Urge → Action → Reward → Pattern → Reset, lalu menunjukkan bahwa setiap pola, termasuk yang merugikan, selalu punya fungsi tersembunyi yang membuatnya bertahan.</p><p><br></p><p>Ditulis oleh Bayu Setya Budi, S.S (Mas Bay), Trainer, Coach, dan Hypnotherapist, Founder Jaggad Academy. Setiap bab berisi tabel diagnosis, kisah nyata, prinsip kunci, dan lembar kerja.</p><p><br></p><p>Isi 10 babnya:</p><p></p><ul><li>Bab 1 — memetakan loop otomatis di lima area hidup: kerja, relasi, uang, kesehatan, dan produktivitas, serta tiga tanda kebiasaan berubah menjadi jebakan</li><li>Bab 2 — memetakan pemicu eksternal (waktu, tempat, orang, situasi) dan internal (emosi, kondisi fisik, pikiran otomatis, luka lama)</li><li>Bab 3 — memperlambat urutan Thought → Feeling → Urge → Behavior dan menemukan decision point berdurasi 3–10 detik</li><li>Bab 4 — membongkar enam reward tersembunyi: avoidance, approval, certainty, comfort, control, dan relief</li><li>Bab 5 — mengenali empat wajah self-sabotage (procrastination, perfectionism, over-preparation, quitting early) dan mengganti label diri dengan observasi spesifik</li><li>Bab 6 — membedakan familiar dan functional, serta membedakan discomfort of growth dari warning sign</li><li>Bab 7 — merancang friction design, if-then plan, dan micro-action dua menit agar tidak bergantung pada kemauan</li><li>Bab 8 — memasang respons pengganti lewat mental rehearsal dan behavioral rehearsal, lalu menabung evidence baru</li><li>Bab 9 — memperlakukan relapse sebagai data dengan aturan never miss twice dan 10-Minute Reset Review</li><li>Bab 10 — memilih satu pola prioritas, indikator perilaku terukur, weekly review, dan sistem akuntabilitas 30 hari</li></ul><p></p><p><br></p><p>Bonus produk: Pattern Audit 20 Pertanyaan, 30-Day Reset Tracker dengan 4 weekly review, template If-Then Plan, Personal Trigger Map, dan Relapse Review Sheet untuk 4 insiden.</p><p><br></p><p>Master toolkit: kamus 24 bentuk self-sabotage, 6 studi kasus nyata, 20 strategi friction design, Pattern Interrupt Card, Evidence Log, audit 4 area hidup, panduan mitra akuntabilitas, dan glosarium.</p><p><br></p><p><b>Pola tidak hilang karena kamu menyesalinya. Pola berubah karena kamu menginterupsinya, berulang kali.</b></p>',
  '["Kamu bisa memetakan pola berulang di lima area hidup secara spesifik, bukan sekadar merasa ada yang salah","Kamu tahu pemicu eksternal dan internal yang menyalakan perilaku lama","Kamu menemukan reward tersembunyi yang selama ini membuat pola bertahan","Kamu bisa menghentikan self-sabotage dengan mengganti label diri menjadi observasi yang bisa diuji","Kamu bisa membedakan rasa canggung pertumbuhan dari tanda bahaya yang sesungguhnya","Kamu punya friction design dan if-then plan untuk momen rawan, tanpa mengandalkan kemauan","Kamu punya respons pengganti yang sudah dilatih sebelum situasi sulit datang","Kamu tidak lagi menyerah total setelah satu kali slip","Kamu menjalankan reset 30 hari dengan satu pola prioritas, indikator terukur, dan rekan akuntabilitas","Kamu berhenti menyalahkan diri dan mulai mendesain sistem perilaku yang bekerja"]',
  '[{"title":"EBOOK Behavioral Pattern : Reset Your Pattern","duration":"94 Halaman","link":""}]',
  UTC_TIMESTAMP(), UTC_TIMESTAMP(), NULL, NULL, NULL,
  '[]', NULL, NULL, NULL, NULL, 'fixed'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `slug` = 'e-book-behavioral-pattern-reset-your-pattern');

-- ---------------------------------------------------------------------
-- 4. AI + Human Skill — 85 halaman
--    Playbook + Workbook + Master AI Toolkit
-- ---------------------------------------------------------------------
INSERT INTO `products` (
  `name`, `slug`, `previous_slugs`, `category_id`, `price`, `rating`, `total_ratings`,
  `normal_price`, `sold_count`, `image`, `badge`, `status`, `featured`,
  `short_description`, `description`, `benefits`, `materials`,
  `created_at`, `updated_at`, `start_at`, `end_at`, `location`,
  `landing_blocks`, `landing_faq`, `countdown_hours`, `landing_quota_text`,
  `sales_content`, `pricing_type`
)
SELECT
  'E-BOOK Artificial Intelligence : AI + Human Skill',
  'e-book-artificial-intelligence-ai-human-skill',
  NULL, 1, 99000.00, 0.0, 0, 349000.00, 0, NULL, 'NEW', 'published', 0,
  '<b>AI + Human Skill: Tetap Bernilai Saat AI Bisa Melakukan Segala</b><p><br></p><p>Playbook 85 halaman untuk naik dari pengguna AI menjadi AI Strategist: berpikir kritis dengan T.A.N.Y.A., memakai formula prompt K-P-T-F-B, merancang workflow hibrida 80/20, dan memimpin dengan 5 pagar etis. Plus workbook 20 worksheet, 30-Day Sprint, dan 50 prompt siap pakai.</p>',
  '<p>AI tidak akan mengambil pekerjaanmu. Yang terancam adalah nilai yang rendah, karena bagian pekerjaanmu bisa digantikan mesin.</p><p><br></p><p>Kesalahan terbesar memahami disrupsi adalah menyamakan Task dengan Job. AI jarang menghapus sebuah profesi dalam semalam; yang diambil alih adalah tugas yang repetitif, terstruktur, dan berbasis pola. Sementara kemampuan yang tidak bisa ditiru mesin justru makin mahal.</p><p><br></p><p>AI + Human Skill memandu kamu naik tangga dari AI Resistant dan AI User menuju AI Collaborator, lalu AI Strategist — orang yang merancang sistem kerja hibrida, mengambil keputusan di area abu-abu, dan tetap manusiawi di tengah otomatisasi.</p><p><br></p><p>Ditulis oleh Bayu Setya Budi, S.S, Certified Trainer BNSP, NLP Coach, dan Founder Jaggad Academy, yang mendampingi profesional, korporasi, dan instansi sejak 2012.</p><p><br></p><p>Isi 10 babnya:</p><p></p><ul><li>Bab 1 — Task vs. Job, empat tipe manusia di era AI, Hukum Ekonomi Skill, dan AI Impact Map</li><li>Bab 2 — berpikir kritis: filter T.A.N.Y.A. (Teliti fakta, Analisis asumsi, Nilai alternatif, Yakinkan bukti, Ambil keputusan), alur G-C-C-I, dan problem solving akar masalah P-R-O-D-A</li><li>Bab 3 — lima pilar Speak Human (listening, empathy, storytelling, persuasion, connection), audit humanisasi 3 menit sebelum klik kirim</li><li>Bab 4 — formula prompt K-P-T-F-B (Konteks, Peran, Tugas, Format, Batasan) dan iterative prompting 3 putaran</li><li>Bab 5 — learning agility, workflow hibrida 80/20 yang menghemat 8–10 jam per minggu, dan aturan reinvestasi waktu 40/30/30</li><li>Bab 6 — trust dan storytelling 4 babak untuk membangun otoritas di tengah AI fatigue</li><li>Bab 7 — lima pagar etis: privasi data, anti-halusinasi, hak cipta, transparansi, dan akuntabilitas manusia</li><li>Bab 8 — empat protokol deep work: golden focus block 90 menit, sesi berpikir sunyi, batching pesan, dan shutdown ritual</li><li>Bab 9 — second brain dengan sistem C-O-D-E dan empat aset pribadi yang membuat AI berpikir dengan gaya kamu</li><li>Bab 10 — roadmap karier dan bisnis tahan disrupsi 2026–2030</li></ul><p></p><p><br></p><p>Dilengkapi Playbook 4 Profesi Indonesia (karyawan dan manajer korporasi, pemilik bisnis dan UMKM, sales-marketing-creator, trainer-coach-pendidik), 6 studi kasus transformasi, dan panduan membangun AI learning culture di organisasi.</p><p><br></p><p>Bonus 1: Interactive Workbook berisi 20 worksheet dan 30-Day AI Strategist Sprint. Bonus 2: Master Toolkit berisi 50 prompt strategis, 15 template humanisasi pesan, matriks diagnosa masalah AI, 12 jebakan fatal, 25 pertanyaan kritis, 15 prompt lanjutan, dan glosarium 20 istilah.</p><p><br></p><p><b>Teknologi bisa meniru cara kerjamu. Yang tidak bisa ditiru adalah cara kamu berpikir, merasakan, dan memutuskan.</b></p>',
  '["Kamu tahu bagian pekerjaanmu yang paling rentan diambil alih AI dan bagian yang justru makin bernilai","Kamu bisa berpikir kritis terhadap jawaban AI dengan filter T.A.N.Y.A.","Kamu punya alur G-C-C-I dan P-R-O-D-A untuk menyelesaikan masalah sampai ke akarnya","Kamu bisa mengaudit dan memanusiakan pesan hasil AI sebelum dikirim ke klien atau atasan","Kamu menguasai formula prompt K-P-T-F-B dan iterative prompting 3 putaran","Kamu bisa merancang workflow hibrida 80/20 dan menghemat 8-10 jam kerja per minggu","Kamu mengalihkan waktu hemat itu ke relasi, strategi, dan pertumbuhan diri dengan aturan 40/30/30","Kamu membangun otoritas lewat storytelling 4 babak, bukan konten generik yang diabaikan","Kamu paham lima pagar etis dan berani mengambil tanggung jawab atas keputusan berbantuan AI","Kamu punya 50 prompt strategis dan 15 template humanisasi yang siap dipakai Senin pagi"]',
  '[{"title":"EBOOK Artificial Intelligence : AI + Human Skill","duration":"85 Halaman","link":""}]',
  UTC_TIMESTAMP(), UTC_TIMESTAMP(), NULL, NULL, NULL,
  '[]', NULL, NULL, NULL, NULL, 'fixed'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `slug` = 'e-book-artificial-intelligence-ai-human-skill');

-- ---------------------------------------------------------------------
-- 5. Listening Skill — 91 halaman
--    Kerangka L.I.S.T.E.N + ritual S-T-O-P-L + 8 teknik active listening
-- ---------------------------------------------------------------------
INSERT INTO `products` (
  `name`, `slug`, `previous_slugs`, `category_id`, `price`, `rating`, `total_ratings`,
  `normal_price`, `sold_count`, `image`, `badge`, `status`, `featured`,
  `short_description`, `description`, `benefits`, `materials`,
  `created_at`, `updated_at`, `start_at`, `end_at`, `location`,
  `landing_blocks`, `landing_faq`, `countdown_hours`, `landing_quota_text`,
  `sales_content`, `pricing_type`
)
SELECT
  'E-BOOK Communication : Listening Skill',
  'e-book-communication-listening-skill',
  NULL, 1, 99000.00, 0.0, 0, 349000.00, 0, NULL, 'NEW', 'published', 0,
  '<b>Listening Skill: Seni Mendengar yang Membuat Orang Merasa Dipahami, Dipercaya, dan Terhubung</b><p><br></p><p>Ebook 91 halaman: 4 pilar mendengar, 5 perangkap ego, kerangka L.I.S.T.E.N, ritual S-T-O-P-L, 8 teknik active listening, hingga strategic listening untuk leader, sales, CS, dan negosiasi. Plus workbook 12 lembar kerja, jurnal 30 hari, dan 40 skrip siap pakai.</p>',
  '<p>Komunikasi yang hebat bukan hanya soal bagaimana kita berbicara, tetapi bagaimana kita membuat orang merasa didengar.</p><p><br></p><p>Di rapat, semua orang sibuk menyiapkan jawaban. Di percakapan personal, lawan bicara sibuk memeriksa ponsel. Padahal ada jurang lebar antara hearing (menangkap suara) dan listening (menangkap makna) — dan jurang itulah yang membuat banyak hubungan kerja dan relasi personal terasa hambar.</p><p><br></p><p>Listening Skill membedah seni mendengar secara praktis dan terukur, dari fondasi psikologis sampai penerapan di ruang rapat, meja penjualan, dan percakapan sulit.</p><p><br></p><p>Ditulis oleh Bayu Setya Budi, S.S (Mas Bay), Trainer &amp; Coach, penulis, foodpreneur, dan Founder Jaggad Academy dengan filosofi People First. Performance Follows.</p><p><br></p><p>Isi 8 babnya:</p><p></p><ul><li>Bab 1 — empat pilar psikologis (attention, interpretation, empathy, response) dan lima perangkap ego: waiting to speak, rehearsing rebuttal, premature closure, comparison trap, fix-it habit</li><li>Bab 2 — lima level mendengar dalam kerangka L.I.S.T.E.N, dari menangkap kata sampai membaca yang tidak terucap</li><li>Bab 3 — presence: tujuh sinyal bahasa tubuh, bahaya phubbing, dan ritual 5 detik S-T-O-P-L sebelum menyimak</li><li>Bab 4 — delapan teknik active listening: open question, paraphrasing, clarifying, reflecting emotion, summarizing, minimal encourager, strategic silence, echo technique</li><li>Bab 5 — empati tanpa persetujuan: tiga level empati, dan garis tegas antara validasi dan pembenaran</li><li>Bab 6 — strategic listening: alur ASK–LISTEN–CLARIFY–REFLECT–DECIDE untuk leader, peta N-P-C-M-D untuk sales, empathy-first mirroring untuk customer service, dan mendengar dalam negosiasi</li><li>Bab 7 — mendengar di percakapan sulit dan di era digital yang penuh distraksi</li><li>Bab 8 — 30-Day Listening Challenge dan action plan</li></ul><p></p><p><br></p><p>Disertai bedah kasus konkret: karyawan yang merasa kewalahannya tidak divalidasi, klien yang berkata “kemahalan”, pelanggan yang sudah tiga kali menghubungi, dan rapat evaluasi yang hampir berujung konflik.</p><p><br></p><p>Bonus 1: Interactive Listening Workbook berisi 12 lembar kerja dan 30-Day Guided Journal. Bonus 2: Master Listening Toolkit berisi 10 kalimat ajaib, 40 skrip word-for-word (leader, sales, CS, personal), kamus bahasa tubuh, dan kartu saku 60 detik.</p><p><br></p><p><b>Sebelum meminta kinerja terbaik dari orang lain, berikan dulu ruang paling langka di era modern: rasa aman untuk didengar seutuhnya.</b></p>',
  '["Kamu bisa membedakan hearing dan listening, dan tahu kapan kamu hanya menunggu giliran bicara","Kamu mengenali lima perangkap ego yang paling sering memutus percakapan","Kamu bisa memetakan percakapan dengan lima level L.I.S.T.E.N sampai menangkap pesan yang tidak terucap","Kamu hadir utuh lewat ritual S-T-O-P-L dan berhenti phubbing tanpa sadar","Kamu menguasai delapan teknik active listening beserta kalimat praktisnya","Kamu bisa memvalidasi emosi tanpa harus menyetujui atau melanggar batasanmu","Kamu memimpin dengan alur ASK-LISTEN-CLARIFY-REFLECT-DECIDE, bukan jawaban instan","Kamu bisa memetakan Need, Pain, Concern, Motivation, dan Decision Criteria calon klien","Kamu menangani pelanggan marah dengan empathy-first mirroring, bukan jawaban prosedural","Kamu punya 40 skrip siap pakai, jurnal 30 hari, dan kartu saku 60 detik untuk rapat penting"]',
  '[{"title":"EBOOK Communication : Listening Skill","duration":"91 Halaman","link":""}]',
  UTC_TIMESTAMP(), UTC_TIMESTAMP(), NULL, NULL, NULL,
  '[]', NULL, NULL, NULL, NULL, 'fixed'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `slug` = 'e-book-communication-listening-skill');

-- ---------------------------------------------------------------------
-- 6. Men Code — Menjadi Pria Idaman — 99 halaman
-- ---------------------------------------------------------------------
INSERT INTO `products` (
  `name`, `slug`, `previous_slugs`, `category_id`, `price`, `rating`, `total_ratings`,
  `normal_price`, `sold_count`, `image`, `badge`, `status`, `featured`,
  `short_description`, `description`, `benefits`, `materials`,
  `created_at`, `updated_at`, `start_at`, `end_at`, `location`,
  `landing_blocks`, `landing_faq`, `countdown_hours`, `landing_quota_text`,
  `sales_content`, `pricing_type`
)
SELECT
  'E-BOOK Relationship : Men Code Menjadi Pria Idaman',
  'e-book-relationship-men-code-menjadi-pria-idaman',
  NULL, 1, 99000.00, 0.0, 0, 349000.00, 0, NULL, 'NEW', 'published', 0,
  '<b>Men Code: Menjadi Pria Idaman</b><p><br></p><p>Ebook 99 halaman tentang psikologi romansa dan daya tarik pria modern. Pre-test 20 indikator, 6 teori cinta, inner game, grooming dan personal branding, seni berkenalan hingga komitmen jangka panjang, plus toolkit rencana aksi 30 hari.</p>',
  '<p>Ada pria yang cemerlang dalam pekerjaan, tetapi mendadak kikuk dan kelelahan batin begitu memasuki dunia romansa. Ada pula yang sudah berusaha menjadi “pria paling baik” — selalu mengantar, selalu menuruti, selalu mengalah — lalu hanya menerima kalimat: “Kamu terlalu baik buat aku.”</p><p><br></p><p>Men Code bukan kumpulan trik menggoda. Buku ini membedah daya tarik pria dari fondasinya: paradigma cinta, harga diri, mental yang ditempa, karakter, gaya, dan cara berinteraksi dengan hormat di konteks budaya Indonesia.</p><p><br></p><p>Ditulis oleh Bayu Setya Budi, S.S (Mas Bay), praktisi pengembangan diri 14+ tahun di bidang kepemimpinan, komunikasi persuasif, dan psikologi relasi, serta Founder Jaggad Academy.</p><p><br></p><p>Perjalanannya dibagi empat fase — paradigma dan batin, daya tarik dan aura, eksekusi sosial, lalu relasi dan aksi:</p><p></p><ul><li>Bab 1 — peta cinta dan psikologi romansa: Triangular Theory of Love (Sternberg), Color Wheel Model (John Lee), Attachment Theory, Vulnerability and Care, Triadic Brain Systems (Helen Fisher), dan Self-Expansion Model, plus 11 pertanyaan klasik tentang cinta dan konsep cinta sebagai investasi empat modal</li><li>Bab 2 — fondasi batin: inner game, self-love versus egois, menenangkan inner child, dan prinsip hidup yang tidak dijual demi diterima</li><li>Bab 3 — mental baja: mengelola self-talk saat pesan belum dibalas, dan memfilter konten media sosial serta musik yang merusak suasana hati</li><li>Bab 4 — dinamika ketertarikan: bedanya pria yang disukai sebagai teman baik dan pria yang menarik secara romantis, serta membaca sinyal ketertarikan nyata versus kesopanan sosial</li><li>Bab 5 — self-upgrade: kebersihan, kebugaran, gaya berpakaian sesuai karakter, hobi aktif, dan personal branding di dunia nyata maupun digital</li><li>Bab 6 — kode karakter dan magnetic presence: postur, kontak mata, intonasi, menjaga ruang privat, dan berani memimpin rencana tanpa menjadi yes man</li><li>Bab 7 — seni berkenalan di lapangan dan menciptakan impresi pertama tanpa menunggu waktu sempurna</li><li>Bab 8 — seni obrolan hidup: humor ringan, empati, dan mendengar aktif</li><li>Bab 9 — closing number, seni chatting yang tidak terkesan menginterogasi, dan kencan berkesan</li><li>Bab 10 — merawat hubungan dewasa, mengelola konflik tanpa meledak atau kabur, dan komitmen jangka panjang</li></ul><p></p><p><br></p><p>Dilengkapi pre-test 20 indikator daya tarik dengan interpretasi skor (tahap fondasi, akselerasi karakter, penguasaan), kotak praktik di akhir setiap bab, dan Bonus Toolkit berisi Rencana Aksi 30 Hari serta contekan lapangan.</p><p><br></p><p><b>Jadi pria yang dipilih bukan karena mengejar, tetapi karena layak dipercaya.</b></p>',
  '["Kamu tahu skor awal daya tarikmu lewat pre-test 20 indikator dan tahu bab mana yang harus diprioritaskan","Kamu memahami enam teori cinta sehingga berhenti menebak-nebak dinamika romansa","Kamu bisa membedakan infatuation dari kecocokan jangka panjang","Kamu berhenti mengejar validasi dan membangun harga diri yang tidak bergantung pada satu orang","Kamu mampu menenangkan pemicu emosi lama dan menjaga ketenangan saat pesan belum dibalas","Kamu merawat penampilan, kebugaran, dan personal branding secara wajar tanpa kehilangan karakter","Kamu membangun magnetic presence lewat postur, kontak mata, intonasi, dan kepemimpinan yang hangat","Kamu bisa memulai percakapan, menjaga obrolan tetap hidup, dan mengarahkannya ke pertemuan nyata","Kamu memahami batas sehat antara exploring sebelum komitmen dan kesetiaan setelah berkomitmen","Kamu punya rencana aksi 30 hari dan contekan lapangan untuk dipraktikkan, bukan hanya dibaca"]',
  '[{"title":"EBOOK Relationship : Men Code Menjadi Pria Idaman","duration":"99 Halaman","link":""}]',
  UTC_TIMESTAMP(), UTC_TIMESTAMP(), NULL, NULL, NULL,
  '[]', NULL, NULL, NULL, NULL, 'fixed'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `slug` = 'e-book-relationship-men-code-menjadi-pria-idaman');

-- ---------------------------------------------------------------------
-- 7. Sebelum Aku Menemukanmu — novel — 167 halaman (harga khusus)
-- ---------------------------------------------------------------------
INSERT INTO `products` (
  `name`, `slug`, `previous_slugs`, `category_id`, `price`, `rating`, `total_ratings`,
  `normal_price`, `sold_count`, `image`, `badge`, `status`, `featured`,
  `short_description`, `description`, `benefits`, `materials`,
  `created_at`, `updated_at`, `start_at`, `end_at`, `location`,
  `landing_blocks`, `landing_faq`, `countdown_hours`, `landing_quota_text`,
  `sales_content`, `pricing_type`
)
SELECT
  'E-BOOK Novel : Sebelum Aku Menemukanmu',
  'e-book-novel-sebelum-aku-menemukanmu',
  NULL, 1, 50000.00, 0.0, 0, 249000.00, 0, NULL, 'NEW', 'published', 0,
  '<b>Sebelum Aku Menemukanmu: Perempuan-Perempuan yang Mengajariku Pulang</b><p><br></p><p>Novel romansa dan self-discovery dari Mas Bay, 167 halaman edisi kolektor berilustrasi. Kisah Satya dan enam belas perempuan yang mengajarinya arti debar, batas, luka, dan pulang ke diri sendiri — dari Semarang 2008 sampai warung dan panggung hari ini.</p>',
  '<p>“Aku pernah mengira, cinta itu soal menemukan orang yang tepat.”</p><p><br></p><p>Beginilah prolognya: seorang pria tiga puluh tiga tahun duduk di depan laptop yang menyala redup, ponsel tengkurap dan sunyi. Hubungan terakhirnya baru saja berakhir lewat satu pesan singkat. Ia membuka galeri foto, menggulir ke bawah, dan mulai menghitung — enam belas nama, enam belas wajah, enam belas kisah yang bermula dengan debar dan berakhir dengan cara yang berbeda-beda.</p><p><br></p><p>Sebelum Aku Menemukanmu adalah novel romansa sekaligus coming of age. Perjalanan Satya bergerak dari Semarang tahun 2008 yang berbau kapur tulis dan dering Nokia 3100, ke Jogja tempat cinta pertama hancur, ke Jakarta yang mengajarkan tentang uang, karier, dan kesepian yang tidak pernah diceritakan di linimasa, hingga sebuah warung makan dan panggung seminar yang akhirnya memberinya pijakan.</p><p><br></p><p>Ditulis oleh Bayu Setya Budi, S.S (Mas Bay), Trainer, Coach, penulis, foodpreneur, dan Founder Jaggad Academy. Novel ini terinspirasi dari refleksi perjalanan hidup dan dinamika hubungan manusia, dengan nama, latar waktu, serta detail peristiwa yang diselaraskan demi kepentingan penceritaan sastra.</p><p><br></p><p>Tujuh belas bagian di dalamnya membahas hal-hal yang jarang diucapkan terang-terangan:</p><p></p><ul><li>Cinta pertama yang masih sesederhana pesan SMS, dan rahasia yang meretakkan persahabatan lama</li><li>Jogja: kehilangan cinta, restu keluarga, dan kesalahan pertama yang tak bisa ditarik kembali</li><li>Cinta yang datang dari orang lain, dan luka yang tidak bisa disalahkan siapa pun</li><li>Jarak yang tidak selalu mengalahkan cinta, tetapi juga tidak selalu menyelamatkannya</li><li>Jakarta: uang, karier, harga diri, dan kecurigaan yang tumbuh pelan-pelan sampai merusak kepercayaan</li><li>Hampir menjadi keluarga, dua pertunangan, dan dua tahun yang tidak pernah dikenalkan</li><li>Media sosial yang membuat cinta terasa makin jauh</li><li>Orang baik yang juga bisa menyakiti, serta perempuan yang tidak bisa tinggal</li><li>Enam belas perempuan, satu pertanyaan yang sama</li><li>Dari patah hati menjadi pekerjaan hidup: warung, panggung, dan cara baru memahami kecocokan</li></ul><p></p><p><br></p><p>Menjelang akhir, Satya sampai pada satu kesadaran yang tidak ia temukan di enam belas kisah sebelumnya: kecocokan bukan sesuatu yang turun dari langit, melainkan kompromi yang melelahkan — kesediaan mengikis ego sedikit demi sedikit. Dan rumah bukanlah tentang siapa yang kau temui, melainkan siapakah dirimu ketika akhirnya berani berhenti berlari.</p><p><br></p><p><b>Semesta, aku belum menyerah.</b></p>',
  '["Kamu menikmati novel romansa yang jujur tentang debar, luka, dan ego, tanpa ceramah motivasi","Kamu mengikuti perjalanan satu tokoh dari masa SMA 2008 sampai dunia kerja di Jakarta","Kamu melihat bagaimana pola hubungan terbentuk dari pengalaman dan luka yang belum selesai","Kamu mendapat refleksi soal batas, harga diri, dan kepercayaan yang mudah rusak oleh kecurigaan","Kamu memahami bahwa orang baik pun bisa menyakiti, dan tidak semua perpisahan punya penjahat","Kamu melihat peran jarak, restu keluarga, uang, dan media sosial dalam sebuah hubungan","Kamu diajak memaknai patah hati sebagai bahan pertumbuhan, bukan vonis atas diri","Kamu menemukan pesan bahwa kecocokan adalah kompromi yang dirawat, bukan takdir yang menunggu","Kamu menikmati edisi kolektor berilustrasi 167 halaman yang nyaman dibaca bertahap","Kamu dibawa pulang pada satu kesimpulan: rumah adalah kedamaian dengan diri sendiri"]',
  '[{"title":"NOVEL : Sebelum Aku Menemukanmu","duration":"167 Halaman","link":""}]',
  UTC_TIMESTAMP(), UTC_TIMESTAMP(), NULL, NULL, NULL,
  '[]', NULL, NULL, NULL, NULL, 'fixed'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `products` WHERE `slug` = 'e-book-novel-sebelum-aku-menemukanmu');

COMMIT;

-- =====================================================================
-- Verifikasi setelah import (harus muncul 7 baris):
-- =====================================================================
-- SELECT id, name, slug, price, normal_price, badge, status, image
-- FROM products
-- WHERE slug IN (
--   'e-book-self-awareness-why-am-i-like-this',
--   'e-book-self-talk-the-inner-dialogue',
--   'e-book-behavioral-pattern-reset-your-pattern',
--   'e-book-artificial-intelligence-ai-human-skill',
--   'e-book-communication-listening-skill',
--   'e-book-relationship-men-code-menjadi-pria-idaman',
--   'e-book-novel-sebelum-aku-menemukanmu'
-- )
-- ORDER BY id;
