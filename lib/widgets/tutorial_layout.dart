import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../main.dart';
import '../screens/app_shell.dart';
import 'app_buttons.dart';
import 'page_indicator.dart';

// Warna border kartu yang sama dengan kartu di Home.
const Color tutorialCardBorder = Color(0xFFE8EDF5);

// Warna latar ikon yang sama dengan ikon di Home.
const Color tutorialIconTile = Color(0xFFEAF2FF);

// ============================================================
// LAYOUT UTAMA TUTORIAL
// ============================================================

class TutorialLayout extends StatelessWidget {
  final String title;
  final Widget body;
  final int page;
  final VoidCallback? onBack;
  final VoidCallback onNext;
  final String nextText;

  // Jika true, konten diletakkan di tengah layar
  // selama tinggi konten masih muat.
  final bool centerContent;

  const TutorialLayout({
    super.key,
    required this.title,
    required this.body,
    required this.page,
    this.onBack,
    required this.onNext,
    this.nextText = 'NEXT',
    this.centerContent = false,
  });

  void _skip(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const AppShell(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const double verticalPadding = 14;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // BACKGROUND
          Positioned.fill(
            child: Image.asset(
              'assets/images/backgroundnav.png',
              fit: BoxFit.cover,
            ),
          ),

          // LAPISAN PUTIH TRANSPARAN
          Positioned.fill(
            child: Container(
              color: Colors.white.withValues(alpha: 0.22),
            ),
          ),

          Column(
            children: [
              // HEADER: JUDUL DAN TOMBOL SKIP
              SafeArea(
                bottom: false,
                child: SizedBox(
                  height: 52,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: navy,
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: TextButton(
                            onPressed: () => _skip(context),
                            child: const Text(
                              'Skip',
                              style: TextStyle(
                                color: navy,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ISI HALAMAN (DAPAT DI-SCROLL)
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final minHeight = math.max(
                      0.0,
                      constraints.maxHeight - (verticalPadding * 2),
                    );

                    return SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(
                        20,
                        verticalPadding,
                        20,
                        verticalPadding,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minHeight: minHeight),
                        child: Align(
                          alignment: centerContent
                              ? Alignment.center
                              : Alignment.topCenter,
                          child: SizedBox(
                            width: double.infinity,
                            child: body,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // AREA NAVIGASI: INDIKATOR DAN TOMBOL
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.92),
                  border: const Border(
                    top: BorderSide(color: tutorialCardBorder),
                  ),
                ),
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        PageIndicator(current: page),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            if (onBack != null) ...[
                              Expanded(
                                child: SecondaryButton(
                                  text: 'BACK',
                                  onPressed: onBack!,
                                ),
                              ),
                              const SizedBox(width: 10),
                            ],
                            Expanded(
                              child: PrimaryButton(
                                text: nextText,
                                onPressed: onNext,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================
// KOMPONEN BERSAMA UNTUK ISI TUTORIAL
// ============================================================

// Judul halaman tutorial dengan subjudul opsional.
class TutorialHeading extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool centered;

  const TutorialHeading({
    super.key,
    required this.title,
    this.subtitle,
    this.centered = false,
  });

  @override
  Widget build(BuildContext context) {
    final align = centered ? TextAlign.center : TextAlign.start;

    return Column(
      crossAxisAlignment:
          centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          title,
          textAlign: align,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: navy,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(
            subtitle!,
            textAlign: align,
            style: const TextStyle(
              fontSize: 13,
              height: 1.55,
              color: textGrey,
            ),
          ),
        ],
      ],
    );
  }
}

// Kartu putih sederhana, gaya sama dengan kartu di Home.
class TutorialCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const TutorialCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tutorialCardBorder),
      ),
      child: child,
    );
  }
}

// Kotak ikon kecil, gaya sama dengan ikon di Home.
class TutorialIconTile extends StatelessWidget {
  final IconData icon;
  final double size;

  const TutorialIconTile({
    super.key,
    required this.icon,
    this.size = 38,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tutorialIconTile,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Icon(
        icon,
        color: blue,
        size: size * 0.55,
      ),
    );
  }
}
