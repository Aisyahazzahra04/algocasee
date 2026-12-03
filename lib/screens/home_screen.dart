import 'dart:convert';

import 'package:flutter/material.dart';

import '../main.dart';
import '../models/user_model.dart';
import '../models/case_model.dart';
import '../services/database_service.dart';
import '../services/case_service.dart';
import '../widgets/app_buttons.dart';
import 'app_shell.dart';
import 'problem_analysis_screen.dart';
import 'information_identification_screen.dart';
import 'input_output_rules_screen.dart';
import 'logic_builder_screen.dart';
import 'run_simulation_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // ============================================================
  // DATABASE
  // ============================================================

  Future<UserModel?> getUser() async {
    return await DatabaseService.instance.getUser();
  }

  Future<Map<String, dynamic>> getProgress(int userId) async {
    return await DatabaseService.instance.getCurrentProgress(userId);
  }

  Future<int> getCompletedCases(int userId) async {
    return await DatabaseService.instance.getCompletedCaseCount(userId);
  }

  Future<Map<String, Map<String, dynamic>>> getCasesProgress(
    int userId,
  ) async {
    final progressMap = <String, Map<String, dynamic>>{};

    for (int i = 1; i <= 3; i++) {
      final caseId = i.toString().padLeft(2, '0');

      final progress = await DatabaseService.instance.getProgress(
        userId: userId,
        caseId: caseId,
      );

      if (progress != null) {
        progressMap[caseId] = progress;
      }
    }

    return progressMap;
  }

  // ============================================================
  // MEMUAT DATA CASE
  // ============================================================

  Future<CaseModel> _loadCase(String caseId) {
    switch (caseId) {
      case '01':
        return CaseService.loadCase01();
      case '02':
        return CaseService.loadCase02();
      case '03':
        return CaseService.loadCase03();
      case '04':
        return CaseService.loadCase04();
      case '05':
        return CaseService.loadCase05();
      case '06':
        return CaseService.loadCase06();
      case '07':
        return CaseService.loadCase07();
      case '08':
        return CaseService.loadCase08();
      case '09':
        return CaseService.loadCase09();
      case '10':
        return CaseService.loadCase10();
      default:
        throw Exception('Case $caseId tidak ditemukan.');
    }
  }

  // ============================================================
  // MELANJUTKAN PEMBELAJARAN
  // ============================================================

  Future<void> _continueLearning({
    required BuildContext context,
    required int userId,
    required String caseId,
    required int currentStep,
  }) async {
    try {
      final caseData = await _loadCase(caseId);

      if (!context.mounted) return;

      late Widget destination;

      switch (currentStep) {
        case 1:
          destination = ProblemAnalysisScreen(
            caseData: caseData,
            maxReachedStep: 1,
          );
          break;

        case 2:
          destination = InformationIdentificationScreen(
            caseData: caseData,
            maxReachedStep: 2,
          );
          break;

        case 3:
          destination = InputOutputRulesScreen(
            caseData: caseData,
            maxReachedStep: 3,
          );
          break;

        case 4:
          destination = LogicBuilderScreen(
            caseData: caseData,
            maxReachedStep: 4,
          );
          break;

        case 5:
          final savedAlgorithm =
              await DatabaseService.instance.getAlgorithm(
            userId: userId,
            caseId: caseId,
          );

          if (!context.mounted) return;

          if (savedAlgorithm == null || savedAlgorithm.isEmpty) {
            destination = LogicBuilderScreen(
              caseData: caseData,
              maxReachedStep: 5,
            );
          } else {
            final decoded = jsonDecode(savedAlgorithm);

            if (decoded is! List) {
              throw const FormatException(
                'Format algoritma tersimpan tidak valid.',
              );
            }

            destination = RunSimulationScreen(
              caseData: caseData,
              userLogic: List<String>.from(decoded),
            );
          }
          break;

        default:
          destination = ProblemAnalysisScreen(
            caseData: caseData,
            maxReachedStep: 1,
          );
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => destination,
        ),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal membuka pembelajaran: $e'),
        ),
      );
    }
  }

  // ============================================================
  // INFORMASI CASE
  // ============================================================

  String getCaseName(String caseId) {
    switch (caseId) {
      case '01':
        return 'Penataan Taman Sekolah';
      case '02':
        return 'Menghitung Sisa Uang Jajan';
      case '03':
        return 'Menata Buku di Rak Perpustakaan';
      case '04':
        return 'Belanja Perlengkapan Sekolah';
      case '05':
        return 'Menghitung Keliling Taman';
      case '08':
        return 'Menghitung Biaya Parkir Kendaraan';
      case '09':
        return 'Menentukan Biaya Pembelian Tiket';
      default:
        return 'Case $caseId';
    }
  }

  String getCaseDescription(String caseId) {
    switch (caseId) {
      case '01':
        return 'Tentukan informasi dan aturan yang diperlukan untuk menata taman sekolah.';
      case '02':
        return 'Hitung sisa uang jajan setelah digunakan untuk membeli sesuatu.';
      case '03':
        return 'Tentukan cara menata buku di rak perpustakaan.';
      case '04':
        return 'Hitung biaya pembelian perlengkapan sekolah.';
      case '05':
        return 'Tentukan keliling taman berdasarkan panjang dan lebarnya.';
      case '08':
        return 'Tentukan biaya parkir berdasarkan lama waktu kendaraan.';
      case '09':
        return 'Tentukan harga tiket berdasarkan jenis hari.';
      default:
        return 'Selesaikan case dengan memahami masalah dan menyusun logika.';
    }
  }

  // ============================================================
  // JUDUL BAGIAN
  // ============================================================

  Widget _sectionTitle(String title, {VoidCallback? onSeeAll}) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 23,
          decoration: BoxDecoration(
            color: blue,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: textDark,
            ),
          ),
        ),
        if (onSeeAll != null)
          TextButton(
            onPressed: onSeeAll,
            style: TextButton.styleFrom(
              foregroundColor: blue,
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            child: const Row(
              children: [
                Text(
                  'Lihat semua',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(width: 3),
                Icon(Icons.chevron_right_rounded, size: 17),
              ],
            ),
          ),
      ],
    );
  }

  // ============================================================
  // KARTU CASE DI HOME
  // ============================================================

  Widget _buildExploreCaseCard({
    required String number,
    required String title,
    required String description,
    required String status,
    required Color color,
    required IconData icon,
  }) {
    final bool locked = status == 'Locked';
    final bool completed = status == 'Completed';

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: const Color(0xFFE8EDF5),
        ),
        boxShadow: [
          BoxShadow(
            color: navy.withValues(alpha: 0.045),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Center(
              child: completed
                  ? Icon(icon, color: color, size: 23)
                  : Text(
                      number,
                      style: TextStyle(
                        color: color,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: locked ? textGrey : textDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    color: textGrey,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  status.toUpperCase(),
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            locked ? Icons.lock_outline_rounded : icon,
            color: color,
            size: 20,
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<UserModel?>(
      future: getUser(),
      builder: (context, userSnapshot) {
        if (userSnapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: blue),
          );
        }

        if (!userSnapshot.hasData || userSnapshot.data == null) {
          return const Center(
            child: Text(
              'Data pengguna belum tersedia.',
              style: TextStyle(color: textGrey),
            ),
          );
        }

        final user = userSnapshot.data!;
        final userId = user.id!;

        return FutureBuilder<List<dynamic>>(
          future: Future.wait([
            getProgress(userId),
            getCompletedCases(userId),
            getCasesProgress(userId),
          ]),
          builder: (context, dataSnapshot) {
            if (dataSnapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: blue),
              );
            }

            if (dataSnapshot.hasError) {
              return Center(
                child: Text(
                  'Gagal memuat progress: ${dataSnapshot.error}',
                  style: const TextStyle(color: textGrey),
                  textAlign: TextAlign.center,
                ),
              );
            }

            if (!dataSnapshot.hasData) {
              return const Center(
                child: Text(
                  'Data progress belum tersedia.',
                  style: TextStyle(color: textGrey),
                ),
              );
            }

            // DATA DATABASE
            final progressData =
                dataSnapshot.data![0] as Map<String, dynamic>?;

            final completedCases = dataSnapshot.data![1] as int;

            final casesProgress =
                dataSnapshot.data![2]
                    as Map<String, Map<String, dynamic>>;

            final case01Progress = casesProgress['01'];
            final case02Progress = casesProgress['02'];
            final case03Progress = casesProgress['03'];

            final bool case01Completed =
                case01Progress?['status'].toString().toUpperCase() ==
                    'COMPLETED';

            final bool case02Completed =
                case02Progress?['status'].toString().toUpperCase() ==
                    'COMPLETED';

            final bool case03Completed =
                case03Progress?['status'].toString().toUpperCase() ==
                    'COMPLETED';

            // PROGRESS AKTIF
            final String currentCase =
                progressData?['id_case']?.toString() ?? '01';

            final String status =
                progressData?['status']?.toString() ?? 'Available';

            final int currentStep = int.tryParse(
                  progressData?['current_step']?.toString() ?? '1',
                ) ??
                1;

            const int totalCases = 10;

            final double progress =
                (completedCases / totalCases).clamp(0.0, 1.0);

            // WARNA STATUS CASE
            final bool currentCompleted =
                status.toUpperCase() == 'COMPLETED';

            return Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/backgroundnav.png',
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    color: Colors.white.withValues(alpha: 0.22),
                  ),
                ),
                SafeArea(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ==========================================
                        // HEADER
                        // ==========================================

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Hi, ${user.name}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 23,
                                      fontWeight: FontWeight.w900,
                                      color: navy,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  const Text(
                                    'Siap mengasah logika hari ini?',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: textGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: const Color(0xFFE4ECFA),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: blue.withValues(alpha: 0.10),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Image.asset(
                              'assets/images/logo_algocase2.png',
                              width: 50,
                              height: 50,
                              fit: BoxFit.contain,
                            ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 22),

                        // ==========================================
                        // PROGRESS BELAJAR
                        // ==========================================

                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(21),
                            border: Border.all(
                              color: const Color(0xFFE8EDF5),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: navy.withValues(alpha: 0.06),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 43,
                                    height: 43,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFEAF2FF),
                                      borderRadius: BorderRadius.circular(13),
                                    ),
                                    child: const Icon(
                                      Icons.trending_up_rounded,
                                      color: blue,
                                      size: 25,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  const Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Progress Belajar',
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w800,
                                            color: textDark,
                                          ),
                                        ),
                                        SizedBox(height: 3),
                                        Text(
                                          'Perjalanan belajarmu',
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: textGrey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    '${(progress * 100).round()}%',
                                    style: const TextStyle(
                                      fontSize: 19,
                                      fontWeight: FontWeight.w900,
                                      color: blue,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 19),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: LinearProgressIndicator(
                                  value: progress,
                                  minHeight: 9,
                                  backgroundColor: const Color(0xFFE9EDF4),
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                    blue,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 11),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.emoji_events_rounded,
                                    color: Color(0xFFE5A323),
                                    size: 17,
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      '$completedCases dari $totalCases case selesai',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: textGrey,
                                      ),
                                    ),
                                  ),
                                  const Text(
                                    'Terus semangat!',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: navy,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 25),

                        // ==========================================
                        // LANJUTKAN BELAJAR
                        // ==========================================

                        _sectionTitle('Lanjutkan Belajar'),

                        const SizedBox(height: 12),

                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(17),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(21),
                            border: Border.all(
                              color: const Color(0xFFE5ECF6),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: navy.withValues(alpha: 0.07),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 11,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFEAF2FF),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      'CASE $currentCase',
                                      style: const TextStyle(
                                        color: blue,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    'Step $currentStep dari 5',
                                    style: const TextStyle(
                                      color: textGrey,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 15),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 57,
                                    height: 57,
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xFF438DF4),
                                          Color(0xFF2364CC),
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      borderRadius: BorderRadius.circular(17),
                                    ),
                                    child: const Icon(
                                      Icons.psychology_alt_rounded,
                                      color: Colors.white,
                                      size: 31,
                                    ),
                                  ),
                                  const SizedBox(width: 13),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          getCaseName(currentCase),
                                          style: const TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w900,
                                            color: textDark,
                                            height: 1.25,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          getCaseDescription(currentCase),
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: textGrey,
                                            height: 1.45,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 13),
                              Row(
                                children: [
                                  Icon(
                                    currentCompleted
                                        ? Icons.check_circle_rounded
                                        : Icons.play_circle_outline_rounded,
                                    size: 15,
                                    color: currentCompleted ? success : blue,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    'Status: $status',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: currentCompleted ? success : blue,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 15),
                              SizedBox(
                                width: double.infinity,
                                child: PrimaryButton(
                                  text: 'Lanjutkan Belajar',
                                  icon: Icons.arrow_forward_rounded,
                                  onPressed: () {
                                    _continueLearning(
                                      context: context,
                                      userId: userId,
                                      caseId: currentCase,
                                      currentStep: currentStep,
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 25),

                        // ==========================================
                        // JELAJAHI CASE
                        // ==========================================

                        _sectionTitle(
                          'Jelajahi Case',
                          onSeeAll: () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const AppShell(initialIndex: 1),
                              ),
                              (route) => route.isFirst,
                            );
                          },
                        ),

                        const SizedBox(height: 12),

                        _buildExploreCaseCard(
                          number: '01',
                          title: 'Penataan Taman Sekolah',
                          description: 'Tentukan kebutuhan penataan taman.',
                          status: case01Completed ? 'Completed' : 'Available',
                          color: case01Completed ? success : blue,
                          icon: case01Completed
                              ? Icons.check_circle_rounded
                              : Icons.arrow_forward_rounded,
                        ),

                        const SizedBox(height: 10),

                        _buildExploreCaseCard(
                          number: '02',
                          title: 'Menghitung Sisa Uang Jajan',
                          description: 'Hitung sisa uang jajan.',
                          status: case02Completed
                              ? 'Completed'
                              : case01Completed
                                  ? 'Available'
                                  : 'Locked',
                          color: case02Completed
                              ? success
                              : case01Completed
                                  ? blue
                                  : textGrey,
                          icon: case02Completed
                              ? Icons.check_circle_rounded
                              : case01Completed
                                  ? Icons.arrow_forward_rounded
                                  : Icons.lock_outline_rounded,
                        ),

                        const SizedBox(height: 10),

                        _buildExploreCaseCard(
                          number: '03',
                          title: 'Menata Buku di Rak Perpustakaan',
                          description: 'Tentukan cara menata buku.',
                          status: case03Completed
                              ? 'Completed'
                              : case02Completed
                                  ? 'Available'
                                  : 'Locked',
                          color: case03Completed
                              ? success
                              : case02Completed
                                  ? blue
                                  : textGrey,
                          icon: case03Completed
                              ? Icons.check_circle_rounded
                              : case02Completed
                                  ? Icons.arrow_forward_rounded
                                  : Icons.lock_outline_rounded,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
