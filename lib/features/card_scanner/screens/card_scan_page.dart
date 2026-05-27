import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/masked_card.dart';
import '../bloc/card_scanner_bloc.dart';
import '../models/card_details.dart';
import '../widgets/image_preview_box.dart';
import '../widgets/result_field_row.dart';
import '../widgets/scan_action_bar.dart';

class CardScanPage extends StatelessWidget {
  const CardScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Card Scanner')),
      body: SafeArea(
        child: BlocBuilder<CardScannerBloc, CardScannerState>(
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Image preview — updates when scannedImage changes
                  ImagePreviewBox(
                    image: state.scannedImage,
                    placeholderIcon: Icons.credit_card_rounded,
                    placeholderText: 'Card preview will appear here',
                  ),
                  const SizedBox(height: 16),
                  ScanActionBar(
                    isLoading: state.status == CardScanStatus.loading,
                    onCamera: () => context.read<CardScannerBloc>().add(const CardScannerEvent.scanFromCamera()),
                    onGallery: () => context.read<CardScannerBloc>().add(const CardScannerEvent.scanFromGallery()),
                    onReset: state.status != CardScanStatus.initial
                        ? () => context.read<CardScannerBloc>().add(const CardScannerEvent.reset())
                        : null,
                  ),
                  const SizedBox(height: 24),
                  _buildBody(context, state),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, CardScannerState state) {
    switch (state.status) {
      case CardScanStatus.initial:
        return _InfoCard(
          icon: Icons.info_outline_rounded,
          title: 'Ready to Scan',
          message: 'Point camera at a credit or debit card.\nMake sure the card is well-lit and fits the frame.',
          color: const Color(0xFF1A237E),
        );
      case CardScanStatus.loading:
        return const _LoadingCard();
      case CardScanStatus.error:
        return _ErrorCard(message: state.error);
      case CardScanStatus.success:
        final details = state.cardDetails;
        if (details == null) return const _ErrorCard(message: 'Parsing failed');
        return _CardResultCard(details: details);
    }
  }
}

// ─── Result Card ──────────────────────────────────────────────────────────────

class _CardResultCard extends StatelessWidget {
  final CardDetails details;

  const _CardResultCard({required this.details});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Visual card mockup
        _CardMockup(details: details),
        const SizedBox(height: 16),
        // Detailed data table
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.checklist_rounded, color: Color(0xFF1A237E), size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Extracted Details',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: const Color(0xFF1A237E)),
                    ),
                  ],
                ),
                const Divider(height: 20),
                ResultFieldRow(
                  label: 'Card Number',
                  value: details.cardNumber.isNotEmpty ? maskCardNumber(details.cardNumber) : 'Not found',
                  copyable: false,
                ),
                ResultFieldRow(label: 'Card Holder', value: details.holderName ?? 'Not found', copyable: true),
                ResultFieldRow(label: 'Expiry Date', value: details.expiryDate ?? 'Not found'),
                ResultFieldRow(label: 'Luhn Valid', value: details.isValid ? '✓ Valid' : '✗ Invalid', isValid: details.isValid),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CardMockup extends StatelessWidget {
  final CardDetails details;

  const _CardMockup({required this.details});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A237E), Color(0xFF3949AB), Color(0xFF5C6BC0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: const Color(0xFF1A237E).withOpacity(0.4), blurRadius: 16, offset: const Offset(0, 8))],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('OCR SCANNER', style: TextStyle(color: Colors.white70, fontSize: 11, letterSpacing: 2)),
              Icon(Icons.credit_card_rounded, color: Colors.white.withOpacity(0.7), size: 28),
            ],
          ),
          // Chip icon placeholder
          Container(
            width: 44,
            height: 34,
            decoration: BoxDecoration(color: Colors.amber.shade300, borderRadius: BorderRadius.circular(6)),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                details.cardNumber.isNotEmpty ? maskCardNumber(details.cardNumber) : 'XXXX XXXX XXXX XXXX',
                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600, letterSpacing: 2),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('CARD HOLDER', style: TextStyle(color: Colors.white54, fontSize: 9, letterSpacing: 1.5)),
                        const SizedBox(height: 2),
                        Text(
                          details.holderName?.toUpperCase() ?? 'NOT AVAILABLE',
                          style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600, letterSpacing: 0.5),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text('EXPIRES', style: TextStyle(color: Colors.white54, fontSize: 9, letterSpacing: 1.5)),
                      const SizedBox(height: 2),
                      Text(
                        details.expiryDate ?? 'MM/YY',
                        style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Shared state widgets ──────────────────────────────────────────────────────

class _LoadingCard extends StatelessWidget {
  const _LoadingCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
        child: Column(
          children: [
            const CircularProgressIndicator(color: Color(0xFF1A237E)),
            const SizedBox(height: 16),
            Text('Processing image…', style: TextStyle(color: Colors.grey.shade600)),
          ],
        ),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  final String message;

  const _ErrorCard({required this.message});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFFFF3F3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFFFCDD2)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            const Icon(Icons.error_outline_rounded, color: Color(0xFFB71C1C), size: 28),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(color: Color(0xFFB71C1C), fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final Color color;

  const _InfoCard({required this.icon, required this.title, required this.message, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  const SizedBox(height: 4),
                  Text(message, style: TextStyle(color: Colors.grey.shade600, fontSize: 13, height: 1.4)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
