-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 07, 2026 at 11:32 PM
-- Server version: 10.11.19-MariaDB-cll-lve
-- PHP Version: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `jaggadac_main`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Ebook', 'ebook', 'Insight penting yang sudah diringkas dan disaring, supaya Anda bisa memahami topik tertentu tanpa harus membaca puluhan sumber.', 'categories/6a9f6a51ae451.webp', '2026-09-08 01:50:02', '2026-09-08 02:55:21'),
(2, 'Video Kelas', 'video', 'Belajar langsung dari praktisi melalui video yang singkat, fokus, dan dibuat untuk membawa Anda cepat ke inti pembahasan.', 'categories/6a9f767f2e403.webp', '2026-09-08 01:50:02', '2026-09-08 02:55:33'),
(3, 'Webinar', 'webinar', 'Sesi live yang membahas topik relevan dan aktual, lengkap dengan insight praktis serta kesempatan bertanya langsung kepada ahlinya.', 'categories/6a9f79661ce0b.webp', '2026-09-08 01:50:02', '2026-09-08 02:56:38'),
(4, 'Kelas Offline', 'offline', 'Pengalaman belajar tatap muka untuk membahas topik lebih dalam, berdiskusi langsung, dan mendapatkan perspektif yang sulit didapat dari materi online.', 'categories/6a9f797fcc9b4.webp', '2026-09-08 01:50:02', '2026-09-08 02:57:03');

-- --------------------------------------------------------

--
-- Table structure for table `consultation_appointments`
--

CREATE TABLE `consultation_appointments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `booking_code` varchar(255) NOT NULL,
  `customer_name` varchar(255) NOT NULL,
  `whatsapp` varchar(24) NOT NULL,
  `package_slug` varchar(255) NOT NULL,
  `package_name` varchar(255) NOT NULL,
  `option_key` varchar(255) NOT NULL,
  `option_label` varchar(255) NOT NULL,
  `duration_minutes` smallint(5) UNSIGNED NOT NULL,
  `total_price` decimal(15,2) NOT NULL,
  `deposit_amount` decimal(15,2) NOT NULL,
  `consultation_need` text NOT NULL,
  `requested_start_at` datetime NOT NULL,
  `scheduled_start_at` datetime DEFAULT NULL,
  `mentor_key` varchar(255) DEFAULT NULL,
  `mentor_name` varchar(255) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'requested',
  `deposit_due_at` datetime DEFAULT NULL,
  `customer_reschedule_count` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `rejection_reason` text DEFAULT NULL,
  `cancellation_initiator` varchar(255) DEFAULT NULL,
  `cancellation_reason` text DEFAULT NULL,
  `refund_amount` decimal(15,2) DEFAULT NULL,
  `refund_at` datetime DEFAULT NULL,
  `refund_note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `material_progress`
--

CREATE TABLE `material_progress` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `material_index` int(10) UNSIGNED NOT NULL,
  `completed_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_03_08_120415_create_categories_table', 1),
(5, '2026_03_08_120415_update_users_table', 1),
(6, '2026_03_08_120416_01_create_products_table', 1),
(7, '2026_03_08_120416_02_create_transactions_table', 1),
(8, '2026_03_08_120416_03_create_transaction_items_table', 1),
(9, '2026_03_08_120416_04_create_payment_methods_table', 1),
(10, '2026_03_08_120416_05_create_payments_table', 1),
(11, '2026_03_08_120429_create_user_products_table', 1),
(12, '2026_03_08_121050_refine_backend_schema_types', 1),
(13, '2026_03_09_064548_create_site_contents_table', 1),
(14, '2026_03_11_064215_add_schedule_to_products_table', 1),
(15, '2026_03_11_065507_add_date_range_to_products_table', 1),
(16, '2026_03_11_065937_drop_schedule_column_from_products_table', 1),
(17, '2026_03_11_070802_add_location_to_products_table', 1),
(18, '2026_03_18_040933_add_slug_to_products_and_categories_tables', 1),
(19, '2026_03_18_042248_add_slug_to_users_and_payment_methods_tables', 1),
(20, '2026_03_18_042640_add_google_id_to_users_table', 1),
(21, '2026_03_19_023332_add_snap_token_to_transactions_table', 1),
(22, '2026_03_19_042111_add_midtrans_details_to_transactions_table', 1),
(23, '2026_05_26_115425_add_landing_fields_to_products_table', 1),
(24, '2026_05_26_120219_add_landing_blocks_to_products', 1),
(25, '2026_05_26_131739_add_landing_faq_to_products', 1),
(26, '2026_05_26_132007_add_countdown_hours_to_products', 1),
(27, '2026_09_01_000001_add_type_to_payment_methods_table', 1),
(28, '2026_09_02_000001_add_sales_content_to_products_table', 1),
(29, '2026_09_03_130000_normalize_user_statuses', 1),
(30, '2026_09_03_131000_create_material_progress_table', 1),
(31, '2026_09_07_000001_enforce_product_and_category_slug_uniqueness', 1),
(32, '2026_09_10_000001_create_consultation_appointments_and_extend_transactions', 2),
(33, '2026_10_08_000001_add_status_to_products_table', 3),
(34, '2026_10_13_000001_add_pricing_type_to_products_table', 4),
(35, '2026_10_14_000001_add_previous_slugs_to_products_table', 5);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transaction_id` bigint(20) UNSIGNED NOT NULL,
  `payment_method_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `proof_image` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'verifying',
  `rejection_reason` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `transaction_id`, `payment_method_id`, `amount`, `proof_image`, `status`, `rejection_reason`, `created_at`, `updated_at`) VALUES
(1, 5, 1, 100000.00, 'payments/6aee72eb3fda6.webp', 'verified', NULL, '2026-11-07 00:38:03', '2026-12-07 15:45:18');

-- --------------------------------------------------------

--
-- Table structure for table `payment_methods`
--

CREATE TABLE `payment_methods` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'bank_transfer',
  `bank_name` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `account_number` varchar(255) NOT NULL,
  `account_name` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_methods`
--

INSERT INTO `payment_methods` (`id`, `type`, `bank_name`, `slug`, `account_number`, `account_name`, `status`, `created_at`, `updated_at`) VALUES
(1, 'bank_transfer', 'Bank Central Asia (BCA)', 'bank-central-asia-bca-6a9f7da8472cf', '8545654641', 'Gandrik Patria Negara', 1, '2026-09-08 01:50:02', '2026-10-14 06:10:28'),
(3, 'midtrans', 'Midtrans (Otomatis: QRIS, VA, Kartu)', 'midtrans-otomatis-qris-va-kartu-6a9f7da8484e9', '-', 'JAGGAD ACADEMY', 0, '2026-09-08 01:50:02', '2026-09-08 03:14:48');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `previous_slugs` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`previous_slugs`)),
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `price` decimal(15,2) NOT NULL,
  `rating` decimal(3,1) NOT NULL DEFAULT 0.0,
  `total_ratings` int(11) NOT NULL DEFAULT 0,
  `normal_price` decimal(15,2) DEFAULT NULL,
  `sold_count` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `badge` varchar(255) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'draft',
  `featured` tinyint(1) NOT NULL DEFAULT 0,
  `short_description` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `benefits` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`benefits`)),
  `materials` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`materials`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `start_at` datetime DEFAULT NULL,
  `end_at` datetime DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `landing_blocks` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`landing_blocks`)),
  `landing_faq` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`landing_faq`)),
  `countdown_hours` int(11) DEFAULT NULL,
  `landing_quota_text` varchar(255) DEFAULT NULL,
  `sales_content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`sales_content`)),
  `pricing_type` varchar(20) NOT NULL DEFAULT 'fixed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `slug`, `previous_slugs`, `category_id`, `price`, `rating`, `total_ratings`, `normal_price`, `sold_count`, `image`, `badge`, `status`, `featured`, `short_description`, `description`, `benefits`, `materials`, `created_at`, `updated_at`, `start_at`, `end_at`, `location`, `landing_blocks`, `landing_faq`, `countdown_hours`, `landing_quota_text`, `sales_content`, `pricing_type`) VALUES
(1, 'E-BOOK Mental Healt : Mind Reset', 'ebook-mind-reset', NULL, 1, 0.00, 0.0, 0, NULL, 0, 'products/6ace3dfdcdbc2.webp', 'Trending', 'published', 1, '<p>Lelah, overthinking, atau merasa tidak pernah cukup? Panduan praktis dari Bayu Setya Budi (Trainer, Coach &amp; Hypnotherapist) untuk memahami pikiran dan emosi, mencegah burnout, dan tahu kapan harus mencari bantuan profesional. Lengkap dengan latihan dan action plan di setiap bab.</p>', '<p>“Kamu tidak harus selalu baik-baik saja.”</p><p>Di dunia yang menuntut produktivitas tanpa henti, kita sering menjawab “baik-baik saja” padahal di dalam dada ada lelah yang kian menumpuk. Kepala terus berputar memikirkan hal yang belum terjadi, emosi meledak tanpa sebab jelas, dan media sosial membuat kita merasa selalu tertinggal.</p><p>MIND RESET hadir sebagai teman seperjalanan untuk memulihkan diri. Ditulis oleh Bayu Setya Budi (Mas Bay), Trainer, Coach, dan Hypnotherapist dengan pengalaman lebih dari 14 tahun, lulusan UGM, Founder Jaggad Academy, sekaligus Konselor di BRIMOB Polda Jawa Tengah. Buku ini merangkum pengalamannya mendengarkan ratusan cerita, dari mereka yang tampak sukses di luar tetapi rapuh di dalam, menjadi panduan yang mudah dipahami dan langsung bisa dipraktikkan.</p><p>Cocok untuk: pekerja yang lelah dengan rutinitas, mahasiswa dan generasi muda yang sering overthinking atau insecure, siapa pun yang merasa terjebak ekspektasi sosial, serta kamu yang ingin mendampingi teman atau keluarga yang sedang berjuang.</p>', '[\"Mengenali kondisi mental sendiri: self-check enam aspek (energi, emosi, pikiran, hubungan, pekerjaan, tidur) membantumu tahu bagian mana yang perlu perhatian lebih.\",\"Menenangkan pikiran dengan cepat: teknik Pause \\u2013 Notice \\u2013 Name bisa dipakai di mana saja saat kepala mulai kalut.\",\"Memutus rantai overthinking: latihan Fact vs Story dan Worry Time membantumu memisahkan kenyataan dari asumsi yang dibuat rasa cemas.\",\"Berdamai dengan emosi: rumus Feel \\u2013 Understand \\u2013 Respond dan Emotion Journal melatihmu merespons dengan sadar, bukan bereaksi impulsif.\",\"Berhenti membandingkan diri dengan orang lain: Stop Comparing Exercise dan jurnal syukur mengalihkan fokus ke progres dirimu sendiri.\",\"Mencegah burnout lebih dini: metode R.E.S.E.T dan praktik digital detox membantumu memulihkan energi sebelum semuanya terlambat.\",\"Berani menetapkan batas diri: belajar menolak dengan santun agar energimu tidak habis untuk hal yang tidak penting.\",\"Membangun jaring dukungan yang sehat: panduan memilih lingkaran terdekat, meminta tolong dengan jujur, dan menjadi pendengar yang empatik.\",\"Tahu kapan dan ke mana harus mencari bantuan: penjelasan peran konselor, psikolog, dan psikiater, plus tanda bahaya dan langkah saat krisis.\",\"Membantu orang terdekat yang sedang berjuang: tips mendampingi teman tanpa menghakimi dan mendorongnya ke profesional dengan lembut.\",\"Membangun kebiasaan mental sehat jangka panjang: lima pilar (kesadaran diri, regulasi emosi, hubungan sehat, gaya hidup sehat, tujuan hidup) yang bisa dilatih sehari-hari.\",\"Langsung bisa dipraktikkan: latihan dan action plan 7 hari di tiap bab membuat isi buku benar-benar berubah menjadi kebiasaan.\"]', '[{\"title\":\"EBOOK Mental Healt : Mind Reset Password (SehatMental)\",\"duration\":\"66 Halaman\",\"link\":\"https:\\/\\/drive.google.com\\/file\\/d\\/1x6gM_CRbXKdQQA5mHxFCOqNx7pHL2yO1\\/view?usp=sharing\"}]', '2026-09-08 01:50:02', '2026-10-26 07:03:14', NULL, NULL, NULL, '[]', NULL, NULL, NULL, NULL, 'donation'),
(7, 'E-BOOK Communication : Smart Talk', 'e-book-communication-smart-talk', NULL, 1, 99000.00, 0.0, 0, 349000.00, 0, 'products/6adec148bba2f.webp', 'NEW', 'published', 0, '<p><b>Smart Talk: Berbicara Tentang Kekuatan dari Sebuah “Kata”</b></p><p><br></p><p>Ebook praktis untuk belajar bicara yang didengar, dipercaya, dan berpengaruh. Pakai teknik NLP, percakapan hipnotik yang etis, dan rencana aksi 21 hari dari seorang coach dan hypnotherapist.</p>', 'Pernah ngomong panjang lebar, tapi orang cuma “iya-iya” lalu lupa? Atau sebaliknya, ada orang yang bicara sepatah dua patah kata, tapi langsung bikin kamu percaya?<br><br>Bedanya bukan di jumlah kata, tapi di cara kata itu disampaikan.<br><br>Smart Talk adalah ebook panduan komunikasi yang ditulis oleh seorang coach sekaligus hypnotherapist. Isinya membahas kenapa satu kalimat bisa mengubah mood, keputusan, bahkan arah hidup seseorang, dan bagaimana kamu bisa memakai kekuatan itu dengan sengaja dan penuh tanggung jawab.<br><br>Gaya bahasanya santai, seperti ngobrol langsung, penuh contoh sehari-hari, studi kasus nyata, dan latihan yang bisa langsung dicoba. Kamu tidak perlu latar belakang psikologi atau pengalaman public speaking.<br><br>Di dalam ebook ini kamu akan belajar:<br><br><ul><li>Bagaimana kata membentuk pikiran, emosi, dan tindakan, termasuk efek micro-suggestion dalam obrolan sehari-hari</li><li>Cara membaca gaya berpikir lawan bicara (Visual, Auditory, Kinesthetic) lalu menyesuaikan kata-katamu</li><li>Cara membangun rapport lewat mirroring serta pacing &amp; leading, supaya lawan bicara nyaman dan terbuka</li><li>Teknik anchoring untuk mengaitkan kata dengan emosi positif</li><li>Pola bahasa Milton Model dan storytelling hipnotik yang etis, yang mengajak tanpa menggurui dan memengaruhi tanpa memanipulasi</li><li>Teknik bertanya ala coach dan struktur percakapan 3 langkah untuk berbagai situasi</li><li>Bahasa tubuh, nada suara, dan membaca micro-expression</li><li>Cara menulis pesan yang berpengaruh lewat chat, email, media sosial, dan tampil meyakinkan di layar</li><li>Self-talk, reframing pikiran negatif, dan teknik sederhana untuk membangun rasa percaya diri</li></ul><br>Di bagian akhir ada Rencana Aksi 21 Hari yang menyatukan semuanya. Kamu mulai dari fondasi mindset, lanjut ke teknik Smart Talk, lalu menguji bahasa tubuh, suara, dan kehadiran digital di situasi nyata.<br><br>Ebook ini juga menekankan etika: kata dipakai untuk memperkuat orang lain, bukan untuk memanipulasi.<br><br>Cocok untuk: pelajar dan mahasiswa, pekerja kantoran, pemimpin tim, pebisnis dan sales, coach atau mentor, content creator, dan siapa pun yang ingin komunikasinya lebih hidup dan berdampak.<br><br><b>Mulai dari satu kata yang tepat, dan lihat apa yang berubah.</b>', '[\"Kata-katamu lebih didengar dan tidak lagi jadi \\u201cangin lalu\\u201d\",\"Orang lebih mudah percaya dan menghargai ide yang kamu sampaikan\",\"Kamu bisa memotivasi orang lain tanpa terdengar menggurui\",\"Kamu bisa membangun koneksi cepat dengan orang baru lewat rapport\",\"Kamu bisa menyesuaikan gaya bicara dengan tipe orang yang kamu hadapi\",\"Presentasi, negosiasi, dan meeting jadi lebih meyakinkan\",\"Hubungan dengan pasangan, keluarga, teman, dan rekan kerja jadi lebih harmonis\",\"Pesan chat, email, dan caption media sosialmu lebih berpengaruh\",\"Self-talk-mu lebih positif, sehingga mindset dan rasa percaya dirimu ikut terbangun\",\"Kamu lebih percaya diri bicara di depan orang, termasuk lewat Zoom atau kamera\"]', '[{\"title\":\"EBOOK Communication : Smart Talk\",\"duration\":\"110 Halaman\",\"link\":\"https:\\/\\/drive.google.com\\/file\\/d\\/1Ba9Mw6s9YQRWTypJmpKK1eN2CXFa0kph\\/view?usp=sharing\"}]', '2026-10-26 02:56:08', '2026-10-26 07:04:18', NULL, NULL, NULL, '[]', NULL, NULL, NULL, NULL, 'fixed'),
(8, 'E-BOOK Leadership : Bukan boss, Jadilah leader', 'e-book-leadership-bukan-boss-jadilah-leader', NULL, 1, 99000.00, 0.0, 0, 349000.00, 0, 'products/6adef35db7ab1.webp', 'NEW', 'published', 0, '<b>Bukan Bos, Jadilah Leader: Panduan Kepemimpinan di Era Gen Z &amp; AI</b><p><br></p><p>Ebook kepemimpinan praktis untuk memimpin lewat pengaruh, bukan jabatan. Isinya framework, studi kasus, dan latihan untuk membangun tim yang mau bergerak tanpa disuruh.</p><p></p>', 'Kalau besok jabatan Anda dicabut, apakah tim masih mau mendengarkan dan mengikuti Anda?<p><br></p><p>Dulu, jabatan saja sudah cukup untuk memimpin. Sekarang tim Anda bisa lebih ahli, lebih melek teknologi, bebas pindah kerja kapan saja, dan didampingi AI. Gen Z tidak mau lagi diperintah hanya dengan alasan “karena saya atasan”. Yang menentukan sekarang adalah pengaruh, bukan otoritas.</p><p><br></p><p>Ebook ini mengajak Anda berpindah dari sekadar bos yang ditaati menjadi leader yang diikuti dengan sukarela. Pembahasannya disusun bertahap, mulai dari memimpin diri sendiri, memahami karakter anggota tim, berkomunikasi dan bersikap tegas dengan sehat, membangun tim yang mandiri, menemukan talenta tersembunyi, memimpin Gen Z, sampai memimpin berdampingan dengan AI.</p><p><br></p><p>Setiap bab dibuka dengan kisah nyata di dunia kerja, lalu dilanjutkan dengan kerangka yang bisa dipakai, latihan reflektif, dan praktik yang bisa langsung dijalankan minggu ini juga.</p><p><br></p><p>Beberapa framework dan alat praktis di dalamnya:</p><p></p><ul><li>Self-assessment untuk mengukur apakah Anda masih dominan “bos” atau sudah “leader”</li><li>5 Fondasi Leadership dari Dalam dan latihan menemukan blind spot</li><li>Pemetaan karakter tim dengan DISC dan situational leadership</li><li>Formula SBI untuk feedback dan alur percakapan sulit (Observe, Clarify, Feedback, Solution, Commitment)</li><li>Delegation Matrix empat kuadran</li><li>Kerangka Performance, Potential, Character untuk menilai talenta</li><li>7 Pilar Kepemimpinan Era Gen Z</li><li>Kerangka K.O.M.P.A.S. &amp; AI agar teknologi tetap di bawah kendali pemimpin</li><li>Tantangan Reflektif 7 Hari di akhir buku</li></ul><p></p><p><br></p><p>Cocok untuk: team lead dan supervisor baru, manajer, pemilik bisnis dan founder startup, profesional yang bersiap naik jabatan, serta siapa pun yang memimpin tim lintas generasi.</p><p><br></p><p><b>Berhenti mengandalkan jabatan. Mulai membangun alasan bagi orang lain untuk mengikuti Anda.</b></p>', '[\"Anda paham perbedaan bos dan leader, dan tahu posisi Anda saat ini\",\"Anda bisa menemukan blind spot kepemimpinan yang selama ini tidak terlihat\",\"Anda lebih tenang mengelola emosi saat tim lambat atau tertekan\",\"Anda bisa menyesuaikan gaya memimpin dengan karakter dan kesiapan tiap anggota tim\",\"Komunikasi Anda lebih jelas, dan tim berani bertanya serta menyampaikan masalah lebih awal\",\"Anda bisa memberi feedback tanpa membuat orang defensif atau malu\",\"Anda bisa bersikap tegas tanpa jatuh ke pola toxic leadership\",\"Anda lebih siap memimpin Gen Z dengan pendekatan yang mereka hargai\",\"Anda bisa memakai AI sebagai alat bantu tanpa kehilangan kemampuan berpikir dan arah visi\",\"Anda punya rencana aksi dan tantangan 7 hari untuk langsung mempraktikkan isinya\"]', '[{\"title\":\"EBOOK Leadership : Bukan boss, Jadilah leader Password (Jaggad-Academy5758)\",\"duration\":\"86 Halaman\",\"link\":\"https:\\/\\/drive.google.com\\/file\\/d\\/1Y1Uf4MBHQdORa5jQycycICmQAxkLoqkq\\/view?usp=sharing\"}]', '2026-10-26 06:29:49', '2026-10-26 07:03:47', NULL, NULL, NULL, '[]', NULL, NULL, NULL, NULL, 'fixed'),
(9, 'E-BOOK Communication : People Skill', 'e-book-communication-people-skill', NULL, 1, 99000.00, 0.0, 0, 349000.00, 0, 'products/6adefa803dd28.webp', 'NEW', 'published', 0, '<b>People Skills: Seni Memahami, Berkomunikasi, dan Mempengaruhi Orang Tanpa Kehilangan Diri Sendiri</b><p><b><br></b></p><p>Ebook praktis untuk membaca perilaku orang, membuat percakapan lebih nyaman, menghadapi orang sulit, dan mempengaruhi tanpa memanipulasi. Dilengkapi 30-Day People Skills Challenge.</p><p></p>', 'Capek berinteraksi dengan orang lain? Terlalu sering mengiyakan demi menjaga kedamaian, lalu pulang dengan kepala pusing dan merasa kehilangan diri sendiri?<p><br></p><p>Masalah terbesar dalam kerja dan hidup sering kali bukan kurangnya kemampuan, tapi ketidakmampuan menavigasi dinamika antarmanusia: salah paham, rekan yang keras kepala, atasan yang menyebalkan, atau percakapan sulit yang terus ditunda.</p><p><br></p><p>People Skills adalah peta untuk membaca situasi sosial dan memahami cara kerja pikiran orang di sekitarmu. Buku ini bukan tentang mengubah kepribadian atau jadi people pleaser. Isinya tentang bagaimana berbicara dan bertindak tegas tanpa kehilangan integritas dan keaslianmu.</p><p><br></p><p>Setiap bab disusun dengan pola yang sama: konsep inti, contoh kasus nyata di dunia kerja dan kehidupan sosial, cara praktis yang bisa dicoba, lalu Call to Action untuk dipraktikkan minggu itu juga. Semuanya diakhiri 30-Day People Skills Challenge supaya ilmunya tidak berhenti jadi bacaan.</p><p><br></p><p>Di dalam ebook ini kamu akan belajar:</p><p><br></p><p></p><ul><li>Membaca lapisan di balik kata: kebutuhan dasar, pemicu emosi, dan cara orang melihat realitas</li><li>Memakai dasar NLP untuk mengenali gaya komunikasi orang (Visual, Auditory, Kinesthetic)</li><li>Membuka percakapan, membangun rapport, active listening, serta pacing &amp; leading</li><li>Menyampaikan pesan yang mudah dipahami, dari rapat sampai presentasi ke pimpinan</li><li>Menghadapi orang yang keras kepala, emosional, manipulatif, dan menyebalkan tanpa ikut terbawa emosi</li><li>Membawakan percakapan yang tidak nyaman: menegur teman, menolak permintaan, hingga meminta kenaikan gaji</li><li>Mempengaruhi lewat kepercayaan, framing, dan bahasa emosional, dengan niat yang jujur</li><li>Membangun reputasi sebagai orang yang menyenangkan diajak bekerja sama</li></ul><p></p><p><br></p><p>Cocok untuk: karyawan dan profesional, fresh graduate, mahasiswa, team lead, pebisnis, sales, serta siapa pun yang ingin hubungan kerja dan sosialnya lebih ringan dan lebih sehat.</p><p><br></p><p><b>Berhenti merasa lelah dengan orang lain. Mulai jadikan relasi sebagai kekuatan terbesarmu.</b></p>', '[\"Kamu paham alasan di balik perilaku orang, sehingga tidak mudah tersinggung atau menghakimi\",\"Kamu bisa mengenali pemicu emosimu sendiri sebelum bereaksi berlebihan\",\"Kamu bisa menyesuaikan gaya bicara dengan cara orang memproses informasi\",\"Kamu bisa memulai obrolan tanpa canggung, bahkan dengan orang yang baru dikenal\",\"Orang merasa nyaman dan terbuka saat berbicara denganmu\",\"Kamu bisa menghadapi orang sulit dengan tenang, memakai jeda 3 detik dan langkah yang jelas\",\"Kamu bisa menegur, menolak, dan menyampaikan hal tidak nyaman tanpa merusak hubungan\",\"Kamu punya rumus siap pakai untuk situasi nyata, seperti menegur teman atau meminta kenaikan gaji\",\"Kamu bisa membangun batasan yang sehat tanpa merasa bersalah\"]', '[{\"title\":\"EBOOK Communication : People Skill Password (Jaggad-Academy5758)\",\"duration\":\"63 Halaman\",\"link\":\"https:\\/\\/drive.google.com\\/file\\/d\\/1Rw3tAxbNTXRAg3PdI6JZyK--b_5lnkBK\\/view?usp=sharing\"}]', '2026-10-26 07:00:16', '2026-10-26 07:00:19', NULL, NULL, NULL, '[]', NULL, NULL, NULL, NULL, 'fixed'),
(10, 'E-BOOK Negotiation : Negotiation Psychology', 'e-book-negotiation-negotiation-psychology', NULL, 1, 99000.00, 0.0, 0, 349000.00, 0, 'products/6adf049129320.webp', 'NEW', 'published', 0, '<b>Negotiation Psychology: Seni Mendapatkan Apa yang Anda Inginkan Tanpa Membuat Orang Lain Merasa Kalah</b><p><br></p><p>Ebook negosiasi berbasis psikologi untuk memahami cara berpikir lawan bicara, mengelola emosi, dan mencapai kesepakatan win-win. Dilengkapi framework P.R.O.D.E.A.L, teknik menghadapi “kemahalan”, dan lembar kerja praktis.</p>', 'Kapan terakhir kali Anda bernegosiasi? Mungkin hari ini, tanpa Anda sadari.<p><br></p><p>Meminta kenaikan gaji, menawarkan harga ke klien, meminta diskon, membagi tugas dalam tim: semuanya negosiasi. Banyak orang gagal bukan karena produknya jelek atau argumennya lemah, tetapi karena tidak memahami apa yang sebenarnya terjadi di kepala lawan bicara, dan tidak mampu mengendalikan emosi sendiri saat situasi memanas.</p><p><br></p><p>Negotiation Psychology membuka sisi yang jarang dibahas: mengapa orang berkata “tidak”, apa yang tersembunyi di balik kata “mahal” dan “saya pikir-pikir dulu”, dan bagaimana menjawabnya tanpa berdebat, tanpa mengobral diskon, dan tanpa merusak hubungan.</p><p><br></p><p>Ditulis oleh Bayu Setya Budi, S.S (Trainer &amp; Coach, Foodpreneur, Author, Founder Jaggad Academy), ebook ini dikemas praktis. Setiap bab berisi konsep inti, contoh kasus nyata, skrip kalimat yang bisa langsung dipakai, serta latihan dan Call to Action untuk dipraktikkan hari itu juga.</p><p><br></p><p>Di dalam ebook ini kamu akan belajar:</p><p><br></p><p></p><ul><li>Memahami mengapa keputusan manusia lebih digerakkan emosi daripada logika</li><li>Memakai framework VALUE untuk memetakan nilai, kecemasan, ketakutan kehilangan, urgensi, dan emosi lawan bicara</li><li>Menggali kepentingan di balik posisi dengan alur Position, Interest, Need</li><li>Mengenali 4 gaya negosiasi (Analyzer, Driver, Relator, Expressive) dan menyesuaikan cara bicara</li><li>Mendengarkan secara aktif dengan siklus 5 tahap dan aturan 70/30</li><li>Memakai framing dan reframing, formula A-E-R-R, dan Power Questions untuk menangani keberatan</li><li>Memahami psikologi harga: price anchoring, value stacking, dan 5 alternatif pengganti diskon</li><li>Tetap tenang saat ditekan, diremehkan, atau ditawar terlalu rendah lewat Pause Technique (STOP)</li><li>Menyusun negosiasi dari awal sampai deal dengan framework 7 langkah P.R.O.D.E.A.L, termasuk BATNA</li><li>Menciptakan kesepakatan win-win yang tetap tegas, dan membedakan negosiasi dari manipulasi</li></ul><p></p><p><br></p><p>Di dalamnya juga ada alat bantu siap pakai: Negotiation Awareness Test, latihan Rewrite Your Words, Build Your Offer (3 tier penawaran), Trigger Simulation, Negotiation Preparation Sheet, dan 10 Golden Rules of Negotiation.</p><p><br></p><p>Cocok untuk: sales dan marketer, pemilik bisnis dan UMKM, freelancer, profesional yang ingin bernegosiasi gaji, manajer, serta siapa pun yang ingin berani meminta dan tetap menjaga hubungan.</p><p><br></p><p><b>Dapatkan apa yang Anda inginkan, tanpa membuat orang lain merasa kalah.</b></p>', '[\"Anda paham alasan di balik penolakan, sehingga tidak lagi menganggapnya serangan pribadi\",\"Anda bisa membaca kebutuhan dan kekhawatiran tersembunyi lawan bicara\",\"Anda bisa menggali kepentingan sebenarnya di balik tuntutan yang kaku\",\"Anda bisa menyesuaikan gaya komunikasi dengan tipe lawan bicara\",\"Anda bisa menjawab keberatan \\u201ckemahalan\\u201d tanpa langsung memberi diskon\",\"Anda bisa mengemas penawaran dengan value stacking dan price anchoring\",\"Anda punya 5 alternatif cerdas pengganti diskon\",\"Anda bisa mencapai kesepakatan win-win tanpa mengorbankan posisi Anda\"]', '[{\"title\":\"EBOOK Negotiation : Negotiation Psychology Password (Jaggad-Academy5758)\",\"duration\":\"53 Halaman\",\"link\":\"https:\\/\\/drive.google.com\\/file\\/d\\/1aeBnXtTiMVxYH7qd20K92iAXpOnwOjTH\\/view?usp=sharing\"}]', '2026-10-26 07:43:13', '2026-10-26 09:11:27', NULL, NULL, NULL, '[]', NULL, NULL, NULL, NULL, 'fixed'),
(11, 'E-BOOK Public Speaking : Speak Your Truth', 'e-book-public-speaking-speak-your-truth', NULL, 1, 99000.00, 0.0, 0, 349000.00, 0, 'products/6adf0be6194ce.webp', 'NEW', 'published', 0, '<b>Speak Your Truth: Panduan Praktis Public Speaking untuk Tampil Percaya Diri dan Berdampak</b><p><br></p><p>Ebook public speaking yang padat dan praktis, dari mengatasi gugup, menyusun pesan, storytelling, presentasi, sampai pitching. Dilengkapi 7-Day Speaking Challenge dan toolkit siap pakai.</p>', 'Setiap orang punya suara yang layak didengar. Hanya saja, belum semua orang tahu caranya.<p><br></p><p>Pernahkah kamu merasa sudah menyiapkan materi dengan matang, tapi tetap gugup, blank di tengah presentasi, atau bicara panjang lebar sementara pendengar malah bingung? Public speaking bukan bakat bawaan dan bukan soal menjadi orang lain yang lebih berani. Ini soal menemukan cara paling natural untuk menyampaikan apa yang sudah ada dalam dirimu.</p><p><br></p><p>Speak Your Truth adalah panduan public speaking yang sengaja dibuat pendek, padat, dan langsung bisa dipraktikkan. Setiap bab mengikuti alur yang konsisten: Insight, Penjelasan, Contoh, Teknik, Praktik, Challenge. Jadi kamu tidak sekadar mengoleksi teori, tetapi langsung merekam diri, mengevaluasi, dan mengulang.</p><p><br></p><p>Ditulis oleh Bayu Setya Budi (Mas Bay), Trainer &amp; Coach profesional bersertifikasi BNSP, Foodpreneur, penulis, sekaligus Founder Jaggad Academy, yang mendampingi profesional, korporasi, dan instansi sejak 2012.</p><p><br></p><p>Di dalam ebook ini kamu akan belajar:</p><p><br></p><p></p><ul><li>Memahami kenapa kita takut bicara, dan menurunkan kepanikan dengan teknik Cognitive Labeling serta ritual 4 langkah sebelum tampil</li><li>Bergeser dari fokus pada diri sendiri ke fokus pada audiens</li><li>Menyampaikan pesan dengan jelas lewat prinsip One Message dan Teknik 3 Points</li><li>Mengatur bahasa tubuh dan suara (volume, intonasi, tempo, jeda) agar pesan tidak terdengar datar</li><li>Bercerita dengan formula Situasi, Masalah, Perjuangan, Perubahan, Makna</li><li>Menyusun presentasi dengan kerangka OPEN, MESSAGE, STORY, SOLUTION, CLOSE dan membuka dengan kuat dalam 5 detik pertama</li><li>Melakukan pitching dengan formula Problem, Solution, Value, Proof, Ask</li><li>Meyakinkan orang secara etis, termasuk saat menjawab keberatan seperti “mahal”</li><li>Menemukan gaya bicara pribadi yang autentik</li></ul><p></p><p><br></p><p><b>Di bagian akhir tersedia The Speak Your Truth Toolkit: variasi pembuka (Opening Vault), anatomi cerita, Q&amp;A Shield untuk pertanyaan sulit, Emergency Reset saat lupa materi, rubrik evaluasi harian, dan panduan 7-Day Speaking Challenge.</b></p><p><br></p><p>Cocok untuk: karyawan dan fresh graduate, mahasiswa, pemilik bisnis dan UMKM, sales dan marketer, trainer, serta siapa pun yang ingin berani bersuara di rapat, presentasi, dan interview.</p><p><br></p><p>Mulai hari ini. Satu kalimat yang berani diubah, satu cerita yang dibagikan dengan jujur, bisa mengubah cara dunia mendengarkanmu.</p>', '[\"Kamu paham asal rasa gugup dan punya cara menenangkannya sebelum bicara\",\"Kamu lebih percaya diri karena fokus pada nilai untuk audiens, bukan pada penilaian orang\",\"Kamu bisa tampil natural tanpa harus meniru gaya orang lain\",\"Pesanmu lebih jelas, singkat, dan langsung ke inti\",\"Suara dan bahasa tubuhmu mendukung apa yang kamu katakan\",\"Ceritamu lebih mudah diingat dan menyentuh pendengar\",\"Kamu bisa membuka presentasi dengan menarik dalam 5 detik pertama\",\"Kamu punya kerangka presentasi yang membuat audiens tidak tersesat\",\"Kamu bisa presentasi tanpa menghafal dan tanpa terdengar kaku\",\"Kamu bisa pitching ide, produk, atau diri sendiri dalam 30 sampai 60 detik\"]', '[{\"title\":\"EBOOK Public Speaking : Speak Your Truth Password (Jaggad-Academy5758)\",\"duration\":\"72 Halaman\",\"link\":\"https:\\/\\/drive.google.com\\/file\\/d\\/1XeYuls1wm2CCk32Cx6mgtlcvJJ778G3D\\/view?usp=sharing\"}]', '2026-10-26 08:14:30', '2026-10-26 09:10:59', NULL, NULL, NULL, '[]', NULL, NULL, NULL, NULL, 'fixed'),
(12, 'E-BOOK Mental Healt : Forgiveness Therapy', 'e-book-mental-healt-forgiveness-therapy', NULL, 1, 99000.00, 0.0, 0, 349000.00, 0, 'products/6adf1823076a7.webp', 'NEW', 'published', 0, '<b>Forgiveness Therapy: Melepaskan Luka, Menemukan Kekuatan Diri</b><p><br></p><p>Ebook panduan reflektif untuk memahami luka emosional, memaafkan orang lain maupun diri sendiri, dan tetap menjaga batasan. Dilengkapi jurnal 8 latihan, panduan EFT, afirmasi, dan tantangan 7 hari.</p>', 'Dari luar kamu tampak baik-baik saja. Tapi di dalam, ada luka yang diam-diam masih kamu pikul.<p><br></p><p>Mungkin sebuah pengkhianatan, penolakan, atau kata-kata tajam dari masa lalu yang tidak mau pergi. Kamu sudah bilang “aku sudah memaafkan”, tetapi amarah dan sesaknya kembali setiap kali ingatan itu lewat.</p><p><br></p><p>Forgiveness Therapy hadir sebagai ruang refleksi untuk berhenti sejenak, mengenali diri, dan menemukan kembali ketenangan batin. Buku ini meluruskan banyak salah paham tentang memaafkan: memaafkan bukan melupakan, bukan membenarkan, bukan berarti harus berdamai atau kembali dekat dengan orang yang menyakitimu. Memaafkan adalah mengubah hubungan kita dengan masa lalu.</p><p><br></p><p>Ditulis oleh Bayu Setya Budi, Trainer, Coach, Hypnotherapist, dan Foodpreneur, Founder Jaggad Academy, yang mendampingi individu dan organisasi sejak 2012. Isinya dibawakan dengan bahasa hangat, studi kasus, dan latihan yang bisa kamu lakukan sendiri.</p><p><br></p><p>Di dalam ebook ini kamu akan belajar:</p><p><br></p><p></p><ul><li>Memahami apa arti memaafkan dan apa yang bukan bagian darinya</li><li>Mengenali dampak luka yang tidak dilepaskan pada pikiran, emosi, hubungan, dan keputusan</li><li>Memahami kenapa memaafkan terasa sulit (luka yang dalam, rasa tidak adil, kemarahan sebagai perlindungan, identitas sebagai korban)</li><li>Mengenali pemicu luka dan lingkaran luka dengan 5 langkah</li><li>Melakukan self-forgiveness dengan proses 6 tahap: Akui, Pahami, Perbaiki, Pelajari, Lepaskan, Bertumbuh</li><li>Menjalani 7 langkah praktis untuk memproses dan melepaskan luka</li><li>Memaafkan tanpa kehilangan batasan, dan memahami bedanya dengan rekonsiliasi</li><li>Mengetahui kapan sebaiknya mencari bantuan profesional</li></ul><p></p><p><br></p><p>Di bagian akhir ada jurnal pelepasan berisi 8 latihan menulis, serta tiga bonus:</p><p><br></p><p></p><ol><li>EFT for Forgiveness: panduan tapping dan contoh ronde latihan</li><li>Forgiveness Affirmation: afirmasi untuk menemani prosesmu</li><li>7-Day Forgiveness Challenge: dari mengakui luka sampai merebut kembali hidupmu</li></ol><p></p><p><br></p><p>Catatan penting: ebook ini adalah panduan pengembangan diri dan refleksi, bukan pengganti konseling atau terapi dari psikolog atau tenaga profesional. Jika luka terasa sangat berat, kamu tidak harus menanggungnya sendirian.</p><p><br></p><p><b>Kamu tidak harus melupakan masa lalu. Kamu hanya perlu berhenti membiarkannya menulis seluruh ceritamu.</b></p>', '[\"Kamu paham arti memaafkan yang sebenarnya, tanpa merasa harus mengalah atau membenarkan kesalahan orang lain\",\"Kamu bisa mengenali luka emosional yang selama ini tersembunyi\",\"Kamu paham mengapa kamu sulit memaafkan, dan hambatan apa yang menahanmu\",\"Kamu bisa mengenali pemicu yang membuat luka lama terasa kambuh\",\"Kamu punya langkah jelas untuk memaafkan diri sendiri\",\"Kamu bisa memisahkan rasa bersalah (guilt) dari rasa malu (shame)\",\"Kamu punya 7 langkah praktis untuk memproses dan melepaskan luka\",\"Kamu bisa memaafkan sambil tetap menjaga batasan yang sehat\",\"Kamu tahu tanda-tanda kapan perlu mencari bantuan profesional\"]', '[{\"title\":\"EBOOK Mental Healt : Forgiveness Therapy Password (Sehat Mental)\",\"duration\":\"79 Halaman\",\"link\":\"https:\\/\\/drive.google.com\\/file\\/d\\/1ALuUH45R0RhRWf4G7CJAaV3fVANYUQT9\\/view?usp=sharing\"}]', '2026-10-26 09:06:43', '2026-10-26 09:07:03', NULL, NULL, NULL, '[]', NULL, NULL, NULL, NULL, 'fixed');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `site_contents`
--

CREATE TABLE `site_contents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`value`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `site_contents`
--

INSERT INTO `site_contents` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'site_content', '{\"home\":{\"heroBadge\":\"Platform Digital Learning #1 Indonesia\",\"heroTitleLine1\":\"Kuasai Skill Digital,\",\"heroTitleLine2\":\"Akselerasi Karir Anda\",\"heroSubtitle\":\"Pelajari keterampilan digital terbaru dari para mentor berpengalaman. Ebook, Video Kelas, Webinar, dan Kelas Offline tersedia untuk membantu perjalanan sukses Anda.\",\"ctaPrimary\":\"Jelajahi Produk\",\"proofText\":\"Bergabung dengan 5.200+ pelajar yang telah meningkatkan skill mereka\",\"statsTitle\":\"Belajar dengan Bukti, Bukan Sekadar Janji\",\"statsSubtitle\":\"Lihat perjalanan JAGGAD dalam membantu pelajar mengembangkan skill praktis untuk karir dan bisnis.\",\"statsCtaLabel\":\"Jelajahi Semua Produk\",\"statsUsersLabel\":\"Pelajar Aktif\",\"statsSalesLabel\":\"Alumni Sukses\",\"statsProductsLabel\":\"Program Tersedia\",\"heroStats\":[{\"value\":\"25+\",\"label\":\"Mentor Expert\"},{\"value\":\"50+\",\"label\":\"Produk Belajar\"}],\"heroCards\":[{\"image\":\"https:\\/\\/images.unsplash.com\\/photo-1531482615713-2afd69097998?w=900&q=85\",\"title\":\"Belajar dari praktisi\",\"subtitle\":\"Pengalaman industri nyata\",\"url\":\"\\/products\"},{\"image\":\"https:\\/\\/images.unsplash.com\\/photo-1516321318423-f06f85e504b3?w=1200&q=85\",\"title\":\"Kelas yang relevan\",\"subtitle\":\"Belajar fleksibel bersama JAGGAD\",\"url\":\"\\/products\"},{\"image\":\"https:\\/\\/images.unsplash.com\\/photo-1524178232363-1fb2b075b655?w=900&q=85\",\"title\":\"Skill siap dipakai\",\"subtitle\":\"Untuk karir dan bisnis Anda\",\"url\":\"\\/products\"}],\"catTitlePrefix\":\"Berbagai Format\",\"catTitleAccent\":\"Pembelajaran\",\"catSubtitle\":\"Pilih pengalaman belajar yang paling sesuai dengan ritme dan tujuan Anda.\",\"catCtaLabel\":\"Jelajahi Semua Produk\",\"catBreadcrumbLabel\":\"Format Pembelajaran\",\"catBreadcrumbDetail\":\"Detail Format\",\"catProductCountLabel\":\"produk tersedia\",\"catAvailabilityLabel\":\"pilihan belajar tersedia\",\"catDescriptionPrefix\":\"Pelajari\",\"catDescriptionSuffix\":\"bersama\",\"catEmptyText\":\"Belum ada format pembelajaran tersedia.\",\"featuredTitlePrefix\":\"Pilihan\",\"featuredTitleAccent\":\"Terbaik\",\"featuredCtaLabel\":\"Lihat Semua Produk\",\"featuredAllLabel\":\"Semua\",\"featuredEmptyText\":\"Belum ada produk pada kategori ini.\",\"productOverlayLabel\":\"Lihat Detail\",\"productSoldLabel\":\"Terjual\",\"productDetailLabel\":\"Lihat Detailnya\",\"whyJaggadTitleLine1\":\"Platform Pembelajaran\",\"whyJaggadTitleLine2\":\"Terpercaya\",\"whyJaggadSubtitle\":\"Ribuan pelajar telah mempercayakan pengembangan skill mereka kepada JAGGAD ACADEMY.\",\"whyJaggadImage\":\"home\\/6a9f79dff2774.webp\",\"faqTitle\":\"Masih Ada yang Ingin Ditanyakan?\",\"faqSubtitle\":\"Temukan jawaban singkat sebelum memilih pengalaman belajar yang paling sesuai untuk Anda.\",\"faqContactLabel\":\"Masih butuh jawaban? Bicara dengan tim\",\"faqs\":[{\"q\":\"Format pembelajaran apa saja yang tersedia?\",\"a\":\"JAGGAD Academy menyediakan ebook digital, video kelas, webinar live, dan kelas offline. Ketersediaan setiap format dapat dilihat pada katalog produk.\"},{\"q\":\"Bagaimana cara mengakses materi setelah membeli?\",\"a\":\"Setelah pembayaran berhasil diverifikasi, produk yang Anda beli dapat diakses melalui dashboard akun Anda.\"},{\"q\":\"Apakah semua program dapat dipelajari secara mandiri?\",\"a\":\"Ritme belajar mengikuti format program. Ebook dan video kelas dapat dipelajari lebih fleksibel, sedangkan webinar dan kelas offline mengikuti jadwal yang tertera pada halaman produk.\"},{\"q\":\"Metode pembayaran apa yang dapat digunakan?\",\"a\":\"Pilihan pembayaran yang tersedia akan ditampilkan saat checkout, termasuk metode pembayaran otomatis maupun manual yang sedang aktif.\"},{\"q\":\"Bagaimana jika saya masih bingung memilih program?\",\"a\":\"Hubungi tim JAGGAD Academy melalui halaman kontak atau WhatsApp. Kami akan membantu Anda menemukan program yang sesuai dengan tujuan belajar Anda.\"}],\"ctaBannerTitle\":\"Siap Tingkatkan Skill Anda?\",\"ctaBannerDesc\":\"Pilih program yang sesuai dengan tujuan Anda dan mulai belajar dengan ritme yang paling cocok.\",\"ctaBannerBtn\":\"Mulai Belajar Sekarang\",\"ctaSecondary\":\"Lihat Paket Bundling\",\"ctaFormatsTitle\":\"Mulai dari format yang cocok untukmu\",\"footerCtaLabel\":\"Mulai Belajar Sekarang\",\"footerProductsTitle\":\"Produk\",\"footerCompanyTitle\":\"Perusahaan\",\"footerContactTitle\":\"Kontak\",\"footerProductEbookLabel\":\"Ebook Digital\",\"footerProductVideoLabel\":\"Video Kelas\",\"footerProductWebinarLabel\":\"Webinar Live\",\"footerProductOfflineLabel\":\"Kelas Offline\",\"footerAboutLabel\":\"Tentang Kami\",\"footerContactLabel\":\"Kontak\",\"footerRightsText\":\"All rights reserved.\",\"navHomeLabel\":\"Beranda\",\"navProductsLabel\":\"Produk\",\"navAboutLabel\":\"Tentang Kami\",\"navContactLabel\":\"Kontak\",\"navLoginLabel\":\"Masuk\",\"navRegisterLabel\":\"Daftar\",\"features\":[{\"icon\":\"Zap\",\"title\":\"Akses Instan\",\"desc\":\"Nikmati produk digital Anda segera setelah pembayaran berhasil, tanpa menunggu.\"},{\"icon\":\"Shield\",\"title\":\"Akses Seumur Hidup\",\"desc\":\"Satu kali beli, akses selamanya. Termasuk semua update konten di masa mendatang.\"},{\"icon\":\"Award\",\"title\":\"Dijamin Berkualitas\",\"desc\":\"Semua materi dikurasi oleh para expert dengan pengalaman industri yang terbukti.\"},{\"icon\":\"BookOpen\",\"title\":\"Belajar Fleksibel\",\"desc\":\"Pilih format dan waktu belajar yang paling sesuai dengan kebutuhan Anda.\"}]},\"about\":{\"heroTitlePrefix\":\"Belajar bukan sekadar tahu.\",\"heroTitle\":\"Mencerdaskan Generasi Digital\",\"heroDesc\":\"JAGGAD ACADEMY adalah platform edukasi digital yang berfokus pada pengembangan skill praktis bagi mahasiswa, profesional, dan entrepreneur di Indonesia.\",\"heroPrimaryCta\":\"Temukan Program Belajar\",\"heroSecondaryCta\":\"Kenal Lebih Dekat\",\"heroImage\":\"about\\/6a9f79e03b15f.webp\",\"imageCaption\":\"Dari pengetahuan menjadi kemampuan\",\"imageCaptionStrong\":\"Skill yang siap dipakai di dunia nyata.\",\"storyTitle\":\"Cerita di Balik JAGGAD\",\"storyP1\":\"Berawal dari keresahan akan tingginya kesenjangan antara kurikulum akademis dengan kebutuhan industri digital yang sangat cepat berubah.\",\"storyP2\":\"JAGGAD ACADEMY lahir untuk menjadi jembatan bagi mereka yang ingin belajar langsung dari praktisi, menggunakan materi yang up-to-date dan metode yang fleksibel.\",\"visionTitle\":\"Visi\",\"visionDesc\":\"Menjadi platform pembelajaran digital terdepan di Indonesia yang melahirkan generasi profesional kompeten dan siap bersaing di era global.\",\"missionTitle\":\"Misi\",\"missions\":[\"Menyediakan konten pembelajaran berkualitas tinggi yang praktis dan langsung dapat diterapkan\",\"Membangun ekosistem pelajar yang saling mendukung dan mendorong pertumbuhan\",\"Berkolaborasi dengan para profesional terbaik sebagai mentor\",\"Terus berinovasi dalam metode pembelajaran digital\"],\"achievements\":[{\"label\":\"Alumni Sukses\",\"value\":\"10.000+\",\"icon\":\"Users\"},{\"label\":\"Produk Digital\",\"value\":\"50+\",\"icon\":\"BookOpen\"},{\"label\":\"Tingkat Kepuasan\",\"value\":\"98%\",\"icon\":\"Target\"},{\"label\":\"Mentor Expert\",\"value\":\"25+\",\"icon\":\"Award\"}],\"milestones\":[{\"year\":\"2021\",\"text\":\"JAGGAD ACADEMY berdiri dengan 3 produk pertama\"},{\"year\":\"2022\",\"text\":\"Meraih 1.000 pelajar aktif pertama\"},{\"year\":\"2023\",\"text\":\"Ekspansi ke kelas offline dan webinar live\"},{\"year\":\"2024\",\"text\":\"5.200+ pelajar aktif, 50+ produk tersedia\"}],\"proofTitle\":\"Perjalanan yang tumbuh bersama pelajar\",\"proofDesc\":\"Setiap angka mewakili langkah belajar, produk yang disusun, dan kolaborasi yang terus berkembang di ekosistem JAGGAD Academy.\",\"ctaTitle\":\"Mulai dari skill yang paling Anda butuhkan.\",\"ctaDesc\":\"Jelajahi pilihan ebook, video kelas, webinar, dan kelas offline yang dapat disesuaikan dengan tujuan belajar Anda.\",\"ctaPrimary\":\"Jelajahi Produk\",\"ctaSecondary\":\"Konsultasi dengan Tim\"},\"contact\":{\"pageTitle\":\"Hubungi Kami\",\"title\":\"Ada Pertanyaan? Kami Siap Membantu\",\"subtitle\":\"Tim kami siap menjawab pertanyaan Anda seputar produk, metode pembelajaran, atau kerjasama strategis lainnya.\",\"whatsappCta\":\"Konsultasi lewat WhatsApp\",\"whatsappNote\":\"Mulai dari pertanyaan sederhana. Kami bantu arahkan langkah berikutnya.\",\"directTitle\":\"Hubungi tim secara langsung\",\"guideTitle\":\"Mulai dari kebutuhan Anda.\",\"guideSubtitle\":\"Pilih topik yang paling dekat dengan kebutuhan Anda agar percakapan lebih cepat dan relevan.\",\"topics\":[{\"title\":\"Memilih program belajar\",\"desc\":\"Ceritakan tujuan dan cara belajar yang Anda sukai. Tim kami membantu mengarahkan ke pilihan yang tersedia.\"},{\"title\":\"Pembelian dan akses\",\"desc\":\"Tanyakan proses checkout, status pembayaran, atau cara mengakses produk yang sudah dibeli.\"},{\"title\":\"Kolaborasi dan kemitraan\",\"desc\":\"Diskusikan peluang kelas, webinar, program perusahaan, atau bentuk kolaborasi lainnya.\"}],\"formTitle\":\"Lebih nyaman menulis pesan?\",\"formSubtitle\":\"Tinggalkan konteks yang cukup agar tim kami dapat memahami kebutuhan Anda sejak awal.\",\"formNameLabel\":\"Nama lengkap\",\"formNamePlaceholder\":\"Nama Anda\",\"formEmailLabel\":\"Email\",\"formEmailPlaceholder\":\"nama@email.com\",\"formSubjectLabel\":\"Topik\",\"formSubjectPlaceholder\":\"Pilih topik pesan\",\"formMessageLabel\":\"Pesan\",\"formMessagePlaceholder\":\"Ceritakan kebutuhan atau pertanyaan Anda...\",\"formSubmitLabel\":\"Buka email untuk mengirim\",\"formNote\":\"Tombol ini membuka aplikasi email Anda dengan pesan yang sudah disiapkan.\",\"formEmailIntro\":\"Halo tim JAGGAD Academy,\",\"formOpenEmailNotice\":\"Membuka aplikasi email Anda.\",\"phoneLabel\":\"Telepon \\/ WhatsApp\",\"emailLabel\":\"Email\",\"addressLabel\":\"Alamat\",\"email\":\"halo@jaggad.id\",\"phone\":\"+62 812 3456 7890\",\"address\":\"Gedung JAGGAD Digital Hub, Lt. 5, Jl. Sudirman No. 123, Jakarta Selatan\",\"mapsUrl\":null},\"dashboard\":{\"welcomeTitle\":\"Selamat datang kembali\",\"welcomeDescription\":\"Lanjutkan program yang sudah Anda miliki atau temukan materi berikutnya untuk mendukung tujuan belajar Anda.\",\"continueLabel\":\"Lanjutkan belajar\",\"exploreLabel\":\"Jelajahi program\",\"profileLabel\":\"Kelola profil\",\"summaryTitle\":\"Ringkasan akun\",\"ownedLabel\":\"Produk aktif\",\"transactionLabel\":\"Transaksi terbaru\",\"pendingLabel\":\"Menunggu pembayaran\",\"libraryTitle\":\"Koleksi belajar Anda\",\"libraryDescription\":\"Semua program yang sudah aktif tersimpan di sini dan siap dibuka kembali kapan saja.\",\"emptyLibraryTitle\":\"Mulai perjalanan belajar Anda\",\"emptyLibraryDescription\":\"Pilih program yang paling dekat dengan kebutuhan Anda. Setelah pembayaran terverifikasi, akses akan muncul di halaman ini.\",\"openMaterialLabel\":\"Buka materi\",\"transactionsTitle\":\"Transaksi terbaru\",\"transactionsDescription\":\"Pantau status pembayaran dan lihat kembali rincian pembelian Anda.\",\"emptyTransactionTitle\":\"Belum ada transaksi\",\"emptyTransactionDescription\":\"Riwayat pembayaran akan tampil di sini setelah Anda melakukan pembelian.\",\"detailLabel\":\"Lihat detail\",\"repayLabel\":\"Bayar sekarang\",\"changePaymentLabel\":\"Ubah metode\",\"reviewLabel\":\"Sedang ditinjau\"},\"social\":{\"instagram\":\"https:\\/\\/instagram.com\\/jaggad\",\"youtube\":\"https:\\/\\/youtube.com\\/@jaggad\",\"twitter\":\"https:\\/\\/twitter.com\\/jaggad\"},\"branding\":{\"siteName\":\"JAGGAD\",\"siteTagline\":\"Academy\",\"favicon\":\"branding\\/6a9f6a2a08f97.webp\",\"logo\":\"branding\\/6a9f70fdac913.webp\"},\"checkout\":{\"introTitle\":\"Apakah Anda Siap Mengubah Karir Anda?\",\"introSubtitle\":\"Setiap pelajar sukses dimulai dari satu langkah yang berani. Hari ini, Anda sudah di sini \\u2014 itu adalah langkah terbaik.\",\"introQuote\":\"\\\"Investasi terbaik adalah investasi pada ilmu pengetahuan. Dan ilmu yang tepat bisa mengubah hidup Anda selamanya.\\\"\",\"introStats\":[{\"icon\":\"ShieldCheck\",\"value\":\"Akses Selamanya\",\"label\":\"Lifetime Access\"},{\"icon\":\"Clock\",\"value\":\"24\\/7\",\"label\":\"Dukungan Teknis\"}],\"problemSectionTitle\":\"Apakah Anda merasakan ini?\",\"problemIcon\":\"Zap\",\"problems\":[\"Merasa tertinggal di era digital yang bergerak cepat\",\"Skill yang belum relevan dengan kebutuhan industri\",\"Bingung mulai dari mana untuk meningkatkan penghasilan\",\"Belajar sendiri tapi tidak tahu mana yang benar\"],\"explanationTitle\":\"Mengapa Ini Penting untuk Anda?\",\"explanationHeading\":\"Perjalanan Belajar yang Telah Terbukti\",\"journeySteps\":[{\"num\":\"01\",\"title\":\"Dapatkan Fondasi yang Kuat\",\"desc\":\"Mulai dari dasar yang tepat agar setiap langkah selanjutnya menjadi lebih mudah dan efektif.\"},{\"num\":\"02\",\"title\":\"Praktik Langsung dengan Studi Kasus Nyata\",\"desc\":\"Bukan hanya teori \\u2014 setiap materi dilengkapi contoh nyata dari praktisi industri berpengalaman.\"},{\"num\":\"03\",\"title\":\"Bangun Portfolio yang Mengesankan\",\"desc\":\"Terapkan ilmu untuk menciptakan karya nyata yang bisa ditunjukkan kepada klien atau perusahaan.\"},{\"num\":\"04\",\"title\":\"Raih Hasil yang Terukur\",\"desc\":\"Ikuti jalur yang telah membantu ribuan peserta mendapatkan pekerjaan baru atau meningkatkan penghasilan.\"}],\"preCheckoutHeading\":\"Anda Selangkah Lagi! \\ud83c\\udf89\",\"preCheckoutUrgency\":\"\\ud83d\\udd25 Penawaran terbatas! Harga ini hanya berlaku hari ini.\",\"preCheckoutIncludes\":[\"Akses seumur hidup ke semua materi\",\"Sertifikat penyelesaian resmi\",\"Garansi uang kembali 7 hari\",\"Update materi gratis selamanya\",\"Akses komunitas eksklusif peserta\"],\"faqs\":[{\"q\":\"Apakah saya mendapat akses seumur hidup?\",\"a\":\"Ya! Setelah membeli, akses produk ini tidak akan pernah kedaluwarsa.\"},{\"q\":\"Apakah ada garansi uang kembali?\",\"a\":\"Kami memberikan garansi uang kembali 7 hari penuh jika Anda tidak puas.\"},{\"q\":\"Apakah ada sertifikat?\",\"a\":\"Ya, tersedia sertifikat penyelesaian yang dapat Anda tambahkan ke LinkedIn.\"},{\"q\":\"Bagaimana cara mengakses setelah membeli?\",\"a\":\"Setelah pembayaran berhasil, produk langsung dapat diakses di dashboard Anda.\"}]}}', '2026-09-08 01:50:02', '2026-09-08 02:58:40'),
(2, 'ads_promo', '{\"hero\":{\"badge\":\"Penawaran pilihan JAGGAD\",\"title\":\"Pilih program yang tepat untuk langkah berikutnya\",\"subtitle\":\"Bandingkan program, manfaat, dan harga dalam satu halaman yang jelas.\",\"mediaType\":\"image\",\"image\":\"\",\"imageAlt\":\"\",\"videoUrl\":\"\",\"guarantee\":\"Detail akses dan pembelian mengikuti informasi setiap program.\"},\"urgency\":{\"countdownHours\":12,\"quotaText\":\"Penawaran tersedia dalam waktu terbatas.\",\"ctaNote\":\"Periksa detail program sebelum melanjutkan.\"},\"proofItems\":[\"Akses materi dari dashboard Anda\",\"Belajar fleksibel sesuai ritme sendiri\",\"Pilihan program untuk kebutuhan yang berbeda\"],\"offers\":{\"title\":\"Pilih penawaran yang paling relevan\",\"description\":\"Harga dan manfaat ditampilkan langsung dari katalog JAGGAD.\"},\"trust\":{\"title\":\"Keputusan yang jelas sebelum membeli\",\"description\":\"Periksa isi program, harga, dan bentuk aksesnya tanpa harus menebak apa yang akan Anda dapatkan.\",\"items\":[{\"title\":\"Detail yang transparan\",\"description\":\"Harga dan manfaat mengikuti data produk yang aktif.\"},{\"title\":\"Akses terhubung\",\"description\":\"Produk yang dibeli tersedia melalui dashboard pelanggan.\"},{\"title\":\"Bantuan saat dibutuhkan\",\"description\":\"Tim JAGGAD dapat membantu Anda memilih melalui halaman kontak.\"}]},\"cta\":{\"primary\":\"Lihat penawaran\"},\"closing\":{\"title\":\"Sudah menemukan program yang cocok?\",\"description\":\"Pilih penawaran di atas dan periksa kembali detail produknya sebelum melanjutkan.\",\"primary\":\"Pilih promo\",\"secondary\":\"Konsultasi dulu\",\"asideTitle\":\"Masih membandingkan pilihan?\",\"asideDescription\":\"Hubungi tim JAGGAD untuk mendapat arahan berdasarkan tujuan belajar Anda.\"},\"selectedProductIds\":[]}', '2026-09-08 01:50:02', '2026-09-08 01:50:02'),
(3, 'site_settings', '{\"google_client_id\":null,\"google_client_secret\":null,\"google_redirect_url\":\"https:\\/\\/jaggadacademy.com\\/auth\\/google\\/callback\",\"midtrans_server_key\":null,\"midtrans_client_key\":null,\"midtrans_is_production\":false,\"meta_pixel_id\":null,\"meta_access_token\":null,\"mail_mailer\":\"smtp\",\"mail_host\":\"smtp.gmail.com\",\"mail_port\":\"587\",\"mail_username\":\"jaggadacademy@gmail.com\",\"mail_password\":\"Patne5758.\",\"mail_encryption\":\"tls\",\"mail_timeout\":\"30\",\"mail_from_address\":\"jaggadacademy@gmail.com\",\"mail_from_name\":\"JAGGAD ACADEMY\"}', '2026-09-08 01:50:02', '2026-10-15 06:46:20');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transaction_code` varchar(255) NOT NULL,
  `purpose` varchar(255) NOT NULL DEFAULT 'product_purchase',
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `consultation_appointment_id` bigint(20) UNSIGNED DEFAULT NULL,
  `total_amount` decimal(15,2) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `payment_type` varchar(255) DEFAULT NULL,
  `payment_payload` longtext DEFAULT NULL,
  `snap_token` varchar(255) DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `transaction_code`, `purpose`, `user_id`, `consultation_appointment_id`, `total_amount`, `status`, `payment_type`, `payment_payload`, `snap_token`, `paid_at`, `created_at`, `updated_at`) VALUES
(5, 'TRX-O9YWZLYD', 'donation', 7, NULL, 100000.00, 'success', NULL, NULL, NULL, '2026-12-07 15:45:18', '2026-11-07 00:38:03', '2026-12-07 15:45:18'),
(6, 'TRX-9LLXWIZM', 'donation', 8, NULL, 0.00, 'success', 'free_claim', '{\"source\":\"free_claim\"}', NULL, '2026-11-09 10:45:12', '2026-11-09 10:45:12', '2026-11-09 10:45:12');

-- --------------------------------------------------------

--
-- Table structure for table `transaction_items`
--

CREATE TABLE `transaction_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transaction_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `price` decimal(15,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transaction_items`
--

INSERT INTO `transaction_items` (`id`, `transaction_id`, `product_id`, `price`, `created_at`, `updated_at`) VALUES
(5, 5, 1, 100000.00, '2026-11-07 00:38:03', '2026-11-07 00:38:03'),
(6, 6, 1, 0.00, '2026-11-09 10:45:12', '2026-11-09 10:45:12');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `google_id` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `purchase_count` int(11) NOT NULL DEFAULT 0,
  `total_spent` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `role` varchar(255) NOT NULL DEFAULT 'customer'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `slug`, `email`, `google_id`, `avatar`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `phone`, `purchase_count`, `total_spent`, `status`, `role`) VALUES
(1, 'Admin JAGGAD', 'admin-jaggad-6a9f6a000e3aa', 'admin@jaggad.id', NULL, NULL, '2026-09-08 01:50:02', '$2y$12$o8Bumo2K6mJWxI3YpihQHuFkn6wlr8AWZi.ZT9n902fckzbKdd5Ly', NULL, '2026-09-08 01:50:02', '2026-09-08 01:50:56', NULL, 0, 0.00, 'active', 'admin'),
(2, 'Trial User', 'trial-user-6a9f6a000f15b', 'user@gmail.com', NULL, NULL, '2026-09-08 01:50:02', '$2y$12$2JS1V/5KwnSojMmkWcjMg.AX.NBUGIas13T9xt7M8bIYTAhD7GFBm', NULL, '2026-09-08 01:50:02', '2026-09-08 01:50:56', NULL, 0, 0.00, 'active', 'customer'),
(3, 'Haydar', 'haydar-6acf21193e3a0', 'haydar130305@gmail.com', NULL, NULL, NULL, '$2y$12$brGjqVPZVmcGLM.7Yzp16u3.Xb7urSnj6cFxHjfqsrad1Kru6y0..', NULL, '2026-10-14 06:28:41', '2026-10-14 06:28:56', '+6281225562697', 0, 0.00, 'active', 'customer'),
(4, 'haydar', 'haydar-6ad06b945a0d3', 'akundc6669@gmail.com', NULL, NULL, NULL, NULL, NULL, '2026-10-15 05:58:44', '2026-10-15 05:58:44', '081225562697', 0, 0.00, 'Aktif', 'customer'),
(5, 'Muhamad Haydar Aydin Alhamdani', 'muhamad-haydar-aydin-alhamdani-6ad06d0f77fff', 'sobatt163@gmail.com', NULL, NULL, NULL, NULL, NULL, '2026-10-15 06:05:03', '2026-10-15 06:05:03', '+6281225562697', 0, 0.00, 'Aktif', 'customer'),
(6, 'Muhamad Haydar Aydin Alhamdani', 'muhamad-haydar-aydin-alhamdani-6ad08511aba16', 'muhamad.423323019@mhs.polines.ac.id', NULL, NULL, NULL, NULL, NULL, '2026-10-15 07:47:29', '2026-10-15 07:47:29', '+6281225562697', 0, 0.00, 'Aktif', 'customer'),
(7, 'Benz Arya P', 'benz-arya-p-6aee72ead59b5', 'benz.aryaputra@gmail.com', NULL, NULL, NULL, NULL, NULL, '2026-11-07 00:38:02', '2026-11-07 00:38:02', '08112797389', 0, 0.00, 'Aktif', 'customer'),
(8, 'Devina Nugrahani', 'devina-nugrahani-6af1a438ca314', 'cledena9@gmail.com', NULL, NULL, NULL, NULL, NULL, '2026-11-09 10:45:12', '2026-11-09 10:45:12', '088776655', 0, 0.00, 'Aktif', 'customer');

-- --------------------------------------------------------

--
-- Table structure for table `user_products`
--

CREATE TABLE `user_products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `purchased_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_products`
--

INSERT INTO `user_products` (`id`, `user_id`, `product_id`, `purchased_at`, `created_at`, `updated_at`) VALUES
(1, 3, 1, '2026-10-14 06:28:56', '2026-10-14 06:28:56', '2026-10-14 06:28:56'),
(2, 4, 1, '2026-10-15 05:58:44', '2026-10-15 05:58:44', '2026-10-15 05:58:44'),
(3, 5, 1, '2026-10-15 06:05:03', '2026-10-15 06:05:03', '2026-10-15 06:05:03'),
(4, 6, 1, '2026-10-15 07:47:29', '2026-10-15 07:47:29', '2026-10-15 07:47:29'),
(5, 7, 1, '2026-12-07 15:45:18', '2026-11-07 00:38:03', '2026-12-07 15:45:18'),
(6, 8, 1, '2026-11-09 10:45:12', '2026-11-09 10:45:12', '2026-11-09 10:45:12');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Indexes for table `consultation_appointments`
--
ALTER TABLE `consultation_appointments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `consultation_appointments_booking_code_unique` (`booking_code`),
  ADD KEY `consultation_appointments_mentor_key_scheduled_start_at_index` (`mentor_key`,`scheduled_start_at`),
  ADD KEY `consultation_appointments_status_index` (`status`),
  ADD KEY `consultation_appointments_deposit_due_at_index` (`deposit_due_at`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `material_progress`
--
ALTER TABLE `material_progress`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `material_progress_user_id_product_id_material_index_unique` (`user_id`,`product_id`,`material_index`),
  ADD KEY `material_progress_product_id_foreign` (`product_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payments_transaction_id_foreign` (`transaction_id`),
  ADD KEY `payments_payment_method_id_foreign` (`payment_method_id`);

--
-- Indexes for table `payment_methods`
--
ALTER TABLE `payment_methods`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payment_methods_slug_unique` (`slug`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_status_index` (`status`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `site_contents`
--
ALTER TABLE `site_contents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `site_contents_key_unique` (`key`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transactions_transaction_code_unique` (`transaction_code`),
  ADD KEY `transactions_user_id_foreign` (`user_id`),
  ADD KEY `transactions_consultation_appointment_id_foreign` (`consultation_appointment_id`),
  ADD KEY `transactions_purpose_index` (`purpose`);

--
-- Indexes for table `transaction_items`
--
ALTER TABLE `transaction_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transaction_items_transaction_id_foreign` (`transaction_id`),
  ADD KEY `transaction_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_slug_unique` (`slug`),
  ADD UNIQUE KEY `users_google_id_unique` (`google_id`);

--
-- Indexes for table `user_products`
--
ALTER TABLE `user_products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_products_user_id_product_id_unique` (`user_id`,`product_id`),
  ADD KEY `user_products_product_id_foreign` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `consultation_appointments`
--
ALTER TABLE `consultation_appointments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `material_progress`
--
ALTER TABLE `material_progress`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `payment_methods`
--
ALTER TABLE `payment_methods`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `site_contents`
--
ALTER TABLE `site_contents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `transaction_items`
--
ALTER TABLE `transaction_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `user_products`
--
ALTER TABLE `user_products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `material_progress`
--
ALTER TABLE `material_progress`
  ADD CONSTRAINT `material_progress_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `material_progress_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `payments_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_consultation_appointment_id_foreign` FOREIGN KEY (`consultation_appointment_id`) REFERENCES `consultation_appointments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transaction_items`
--
ALTER TABLE `transaction_items`
  ADD CONSTRAINT `transaction_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `transaction_items_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_products`
--
ALTER TABLE `user_products`
  ADD CONSTRAINT `user_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_products_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
