import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/tutorial_layout.dart';
import 'app_shell.dart';

// ============================================================
// HALAMAN 1 — WELCOME TO ALGOCASE
// ============================================================

class TutorialWelcomeScreen extends StatelessWidget {
  const TutorialWelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TutorialLayout(
      title: 'TUTORIAL 1 / 5',
      page: 0,
      centerContent: true,
      onNext: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const TutorialFlowScreen(),
          ),
        );
      },
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/logo_algocase2.png',
            width: 130,
            height: 130,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 24),
          const TutorialHeading(
            title: 'Welcome to AlgoCase',
            subtitle: 'AlgoCase membantu kamu berlatih berpikir logis dan '
                'menyusun algoritma untuk menyelesaikan masalah.\n'
                'Kamu akan belajar secara bertahap, selangkah demi selangkah.',
            centered: true,
          ),
          const SizedBox(height: 24),
          const TutorialCard(
            child: Column(
              children: [
                _IconLine(
                  icon: Icons.menu_book_outlined,
                  text: 'Baca case dan pahami masalahnya',
                ),
                _LineDivider(),
                _IconLine(
                  icon: Icons.account_tree_outlined,
                  text: 'Susun solusi dengan blok logika',
                ),
                _LineDivider(),
                _IconLine(
                  icon: Icons.play_circle_outline,
                  text: 'Uji solusimu lewat simulasi',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// HALAMAN 2 — ALUR UTAMA APLIKASI
// ============================================================

class TutorialFlowScreen extends StatelessWidget {
  const TutorialFlowScreen({super.key});

  static const List<_FlowData> _steps = [
    _FlowData(
      'Membaca dan memahami case',
      'Mulai dari cerita permasalahan pada case.',
    ),
    _FlowData(
      'Menganalisis permasalahan',
      'Tentukan apa yang sebenarnya diminta.',
    ),
    _FlowData(
      'Mengidentifikasi informasi yang relevan',
      'Pilih data penting, abaikan yang tidak perlu.',
    ),
    _FlowData(
      'Menentukan input, output, dan aturan',
      'Tetapkan data masuk, hasil keluar, dan rumusnya.',
    ),
    _FlowData(
      'Menyusun logika algoritma',
      'Rangkai blok instruksi menjadi algoritma.',
    ),
    _FlowData(
      'Menguji solusi melalui simulasi',
      'Jalankan algoritmamu dan lihat hasilnya.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return TutorialLayout(
      title: 'TUTORIAL 2 / 5',
      page: 1,
      centerContent: true,
      onBack: () => Navigator.pop(context),
      onNext: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const TutorialStagesScreen(),
          ),
        );
      },
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const TutorialHeading(
            title: 'Alur Utama Aplikasi',
            subtitle: 'Setiap case dikerjakan dengan urutan berikut.',
            centered: true,
          ),
          const SizedBox(height: 16),
          TutorialCard(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 2),
            child: Column(
              children: List.generate(_steps.length, (index) {
                return _FlowStep(
                  number: index + 1,
                  data: _steps[index],
                  isLast: index == _steps.length - 1,
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _FlowData {
  final String title;
  final String description;

  const _FlowData(this.title, this.description);
}

// Satu langkah alur dengan garis penghubung vertikal.
class _FlowStep extends StatelessWidget {
  final int number;
  final _FlowData data;
  final bool isLast;

  const _FlowStep({
    required this.number,
    required this.data,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 28,
            child: Column(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: const BoxDecoration(
                    color: navy,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '$number',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1.5,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: borderGrey,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 12 : 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Text(
                      data.title,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: textDark,
                      ),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    data.description,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.45,
                      color: textGrey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// HALAMAN 3 — TAHAPAN PEMBELAJARAN
// ============================================================

class TutorialStagesScreen extends StatelessWidget {
  const TutorialStagesScreen({super.key});

  static const List<_StageData> _stages = [
    _StageData(
      icon: Icons.search_rounded,
      title: 'Problem Analysis',
      description: 'Pahami masalah dan apa yang diminta oleh case.',
    ),
    _StageData(
      icon: Icons.fact_check_outlined,
      title: 'Information Identification',
      description: 'Pilih informasi yang penting dan abaikan yang tidak '
          'relevan.',
    ),
    _StageData(
      icon: Icons.swap_horiz_rounded,
      title: 'Input, Output & Rules',
      description: 'Tentukan data masukan, hasil keluaran, dan aturan '
          'pengolahannya.',
    ),
    _StageData(
      icon: Icons.account_tree_outlined,
      title: 'Logic Builder',
      description: 'Susun algoritma dari blok instruksi.',
    ),
    _StageData(
      icon: Icons.play_arrow_rounded,
      title: 'Run Simulation',
      description: 'Jalankan algoritmamu pada data uji dan lihat hasilnya.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return TutorialLayout(
      title: 'TUTORIAL 3 / 5',
      page: 2,
      centerContent: true,
      onBack: () => Navigator.pop(context),
      onNext: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const TutorialCaseScreen(),
          ),
        );
      },
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const TutorialHeading(
            title: 'Setiap Case Punya 5 Tahap',
            subtitle: 'Kerjakan satu tahap pada satu waktu. Tahap berikutnya '
                'terbuka setelah tahap sebelumnya selesai.',
            centered: true,
          ),
          const SizedBox(height: 16),
          TutorialCard(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: List.generate(_stages.length, (index) {
                return Column(
                  children: [
                    if (index > 0) const _LineDivider(),
                    _StageRow(
                      number: index + 1,
                      data: _stages[index],
                    ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _StageData {
  final IconData icon;
  final String title;
  final String description;

  const _StageData({
    required this.icon,
    required this.title,
    required this.description,
  });
}

class _StageRow extends StatelessWidget {
  final int number;
  final _StageData data;

  const _StageRow({
    required this.number,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TutorialIconTile(icon: data.icon),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$number. ${data.title}',
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  data.description,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.45,
                    color: textGrey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// HALAMAN 4 — MENGENAL LOGIC BUILDER
// ============================================================

// Warna blok sama dengan warna blok di Logic Builder.
const Color _declareColor = Color(0xFFEDE9FE);
const Color _inputColor = Color(0xFFDDEAFF);
const Color _processColor = Color(0xFFFFF0B8);
const Color _decisionColor = Color(0xFFF7D5D5);
const Color _outputColor = Color(0xFFD8F7D8);

class TutorialCaseScreen extends StatelessWidget {
  const TutorialCaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TutorialLayout(
      title: 'TUTORIAL 4 / 5',
      page: 3,
      onBack: () => Navigator.pop(context),
      onNext: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const TutorialReadyScreen(),
          ),
        );
      },
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TutorialHeading(
            title: 'Mengenal Logic Builder',
            subtitle: 'Di tahap Logic Builder, kamu menyusun algoritma dari '
                'blok instruksi. Kamu tidak perlu menulis kode program.',
          ),
          const SizedBox(height: 18),

          // DAFTAR INSTRUKSI
          const _SectionLabel('INSTRUKSI'),
          const SizedBox(height: 8),
          const TutorialCard(
            padding: EdgeInsets.fromLTRB(14, 6, 14, 6),
            child: Column(
              children: [
                _InstructionRow(
                  label: 'START',
                  color: navy,
                  darkChip: true,
                  text: 'Penanda awal algoritma. Sudah tersedia otomatis.',
                ),
                _LineDivider(),
                _InstructionRow(
                  label: 'DECLARE',
                  color: _declareColor,
                  text: 'Mendeklarasikan variabel beserta tipe datanya.\n'
                      'Contoh: nilai : Integer',
                ),
                _LineDivider(),
                _InstructionRow(
                  label: 'INPUT',
                  color: _inputColor,
                  text: 'Menerima data masukan ke dalam sebuah variabel.',
                ),
                _LineDivider(),
                _InstructionRow(
                  label: 'PROCESS',
                  color: _processColor,
                  text: 'Mengolah data dengan bentuk variabel = rumus.\n'
                      'Contoh: luas = panjang * lebar',
                ),
                _LineDivider(),
                _InstructionRow(
                  label: 'DECISION',
                  color: _decisionColor,
                  text: 'Memeriksa sebuah kondisi, misalnya nilai >= 75. '
                      'Memiliki dua cabang: TRUE dan FALSE.',
                ),
                _LineDivider(),
                _InstructionRow(
                  label: 'OUTPUT',
                  color: _outputColor,
                  text: 'Menampilkan hasil, yaitu nilai dari sebuah variabel.',
                ),
                _LineDivider(),
                _InstructionRow(
                  label: 'END',
                  color: navy,
                  darkChip: true,
                  text: 'Penanda akhir algoritma. Sudah tersedia otomatis.',
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // TIPE DATA
          const _SectionLabel('TIPE DATA'),
          const SizedBox(height: 8),
          const TutorialCard(
            padding: EdgeInsets.fromLTRB(14, 6, 14, 6),
            child: Column(
              children: [
                _DataTypeRow(
                  name: 'Integer',
                  text: 'Bilangan bulat, misalnya 10',
                ),
                _LineDivider(),
                _DataTypeRow(
                  name: 'Real',
                  text: 'Bilangan desimal, misalnya 3.5',
                ),
                _LineDivider(),
                _DataTypeRow(
                  name: 'String',
                  text: 'Teks, misalnya "Lulus"',
                ),
                _LineDivider(),
                _DataTypeRow(
                  name: 'Boolean',
                  text: 'Nilai benar atau salah',
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // CONTOH MINI CASE
          const _SectionLabel('CONTOH MINI CASE'),
          const SizedBox(height: 8),
          const TutorialCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Cek Kelulusan',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: navy,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Seorang siswa dinyatakan "Lulus" jika nilainya minimal '
                  '75. Jika tidak, statusnya "Belum lulus".',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: textGrey,
                  ),
                ),
                SizedBox(height: 14),
                _FlowLine(label: 'START', color: navy, darkChip: true),
                _FlowLine(
                  label: 'DECLARE',
                  color: _declareColor,
                  text: 'nilai : Integer',
                ),
                _FlowLine(
                  label: 'DECLARE',
                  color: _declareColor,
                  text: 'status : String',
                ),
                _FlowLine(
                  label: 'INPUT',
                  color: _inputColor,
                  text: 'nilai',
                ),
                _FlowLine(
                  label: 'DECISION',
                  color: _decisionColor,
                  text: 'nilai >= 75',
                ),
                _BranchLabel(text: 'TRUE', color: success),
                _FlowLine(
                  label: 'PROCESS',
                  color: _processColor,
                  text: 'status = "Lulus"',
                  indent: 2,
                ),
                _BranchLabel(text: 'FALSE', color: error),
                _FlowLine(
                  label: 'PROCESS',
                  color: _processColor,
                  text: 'status = "Belum lulus"',
                  indent: 2,
                ),
                _FlowLine(
                  label: 'OUTPUT',
                  color: _outputColor,
                  text: 'status',
                ),
                _FlowLine(label: 'END', color: navy, darkChip: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;

  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.5,
        color: textGrey,
      ),
    );
  }
}

// Label kecil berwarna untuk nama instruksi.
class _BlockChip extends StatelessWidget {
  final String label;
  final Color color;
  final bool darkChip;
  final double width;

  const _BlockChip({
    required this.label,
    required this.color,
    this.darkChip = false,
    this.width = 78,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          label,
          maxLines: 1,
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.3,
            color: darkChip ? Colors.white : navy,
          ),
        ),
      ),
    );
  }
}

class _InstructionRow extends StatelessWidget {
  final String label;
  final Color color;
  final bool darkChip;
  final String text;

  const _InstructionRow({
    required this.label,
    required this.color,
    required this.text,
    this.darkChip = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BlockChip(label: label, color: color, darkChip: darkChip),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 12,
                height: 1.45,
                color: textDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DataTypeRow extends StatelessWidget {
  final String name;
  final String text;

  const _DataTypeRow({
    required this.name,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          SizedBox(
            width: 78,
            child: Text(
              name,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: blue,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 12,
                color: textDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Satu baris algoritma pada contoh mini case.
class _FlowLine extends StatelessWidget {
  final String label;
  final Color color;
  final bool darkChip;
  final String? text;
  final int indent;

  const _FlowLine({
    required this.label,
    required this.color,
    this.darkChip = false,
    this.text,
    this.indent = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: indent * 14.0, bottom: 6),
      child: Row(
        children: [
          _BlockChip(
            label: label,
            color: color,
            darkChip: darkChip,
            width: 74,
          ),
          if (text != null) ...[
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text!,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: textDark,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _BranchLabel extends StatelessWidget {
  final String text;
  final Color color;

  const _BranchLabel({
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 14, bottom: 4),
      child: Text(
        '$text:',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          color: color,
        ),
      ),
    );
  }
}

// ============================================================
// HALAMAN 5 — YOU'RE READY
// ============================================================

class TutorialReadyScreen extends StatelessWidget {
  const TutorialReadyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TutorialLayout(
      title: 'TUTORIAL 5 / 5',
      page: 4,
      nextText: 'START LEARNING',
      centerContent: true,
      onBack: () => Navigator.pop(context),
      onNext: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const AppShell(),
          ),
        );
      },
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
            Image.asset(
            'assets/images/logo_algocase.png',
            width: 160,
            height: 160,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 24),
          const TutorialHeading(
            title: "YOU'RE READY!",
            subtitle: 'Kamu telah menyelesaikan tutorial. Di setiap case, '
                'kamu akan berlatih:',
            centered: true,
          ),
          const SizedBox(height: 22),
          const TutorialCard(
            child: Column(
              children: [
                _CheckLine(text: 'Memahami masalah dan informasi penting'),
                _LineDivider(),
                _CheckLine(text: 'Menentukan input, output, dan aturan'),
                _LineDivider(),
                _CheckLine(text: 'Menyusun algoritma dengan Logic Builder'),
                _LineDivider(),
                _CheckLine(text: 'Menguji solusi melalui simulasi'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// KOMPONEN KECIL BERSAMA
// ============================================================

class _IconLine extends StatelessWidget {
  final IconData icon;
  final String text;

  const _IconLine({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          TutorialIconTile(icon: icon, size: 36),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: textDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckLine extends StatelessWidget {
  final String text;

  const _CheckLine({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle_rounded,
            color: success,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: textDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LineDivider extends StatelessWidget {
  const _LineDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(
      height: 1,
      thickness: 1,
      color: lightGrey,
    );
  }
}
