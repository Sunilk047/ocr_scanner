import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/passbook_scanner_bloc.dart';
import '../models/bank_details.dart';
import '../../card_scanner/widgets/image_preview_box.dart';
import '../../card_scanner/widgets/result_field_row.dart';
import '../../card_scanner/widgets/scan_action_bar.dart';

class PassbookScanPage extends StatelessWidget {
  const PassbookScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Passbook Scanner')),
      body: SafeArea(
        child: BlocBuilder<PassbookScannerBloc, PassbookScannerState>(
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ImagePreviewBox(
                    image: state.scannedImage,
                    placeholderIcon: Icons.account_balance_rounded,
                    placeholderText: 'Passbook image will appear here',
                  ),
                  const SizedBox(height: 16),
                  ScanActionBar(
                    isLoading: state.status == PassbookScanStatus.loading,
                    onCamera: () => context.read<PassbookScannerBloc>().add(const PassbookScannerEvent.scanFromCamera()),
                    onGallery: () => context.read<PassbookScannerBloc>().add(const PassbookScannerEvent.scanFromGallery()),
                    onReset: state.status != PassbookScanStatus.initial
                        ? () => context.read<PassbookScannerBloc>().add(const PassbookScannerEvent.reset())
                        : null,
                  ),
                  const SizedBox(height: 24),
                  _buildBody(state),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBody(PassbookScannerState state) {
    switch (state.status) {
      case PassbookScanStatus.initial:
        return _InfoCard(
          icon: Icons.info_outline_rounded,
          title: 'Ready to Scan',
          message: 'Point camera at a bank passbook or document.\nEnsure text is clearly visible and well-lit.',
          color: const Color(0xFF1B5E20),
        );
      case PassbookScanStatus.loading:
        return const _LoadingCard();
      case PassbookScanStatus.error:
        return _ErrorCard(message: state.error);
      case PassbookScanStatus.success:
        final details = state.bankDetails;
        if (details == null) return const _ErrorCard(message: 'Parsing failed');
        return _PassbookResultCard(details: details);
    }
  }
}

// ─── Result Card ──────────────────────────────────────────────────────────────

class _PassbookResultCard extends StatelessWidget {
  final BankDetails details;

  const _PassbookResultCard({required this.details});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _PassbookMockup(details: details),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.checklist_rounded, color: Color(0xFF1B5E20), size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Extracted Details',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: const Color(0xFF1B5E20)),
                    ),
                  ],
                ),
                const Divider(height: 20),
                ResultFieldRow(label: 'Account Holder', value: details.accountHolderName ?? 'Not found', copyable: true),
                ResultFieldRow(label: 'Account Number', value: details.accountNumber ?? 'Not found', copyable: true),
                ResultFieldRow(label: 'IFSC Code', value: details.ifscCode ?? 'Not found', copyable: true),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PassbookMockup extends StatelessWidget {
  final BankDetails details;

  const _PassbookMockup({required this.details});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF43A047)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: const Color(0xFF1B5E20).withOpacity(0.4), blurRadius: 16, offset: const Offset(0, 8))],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.account_balance_rounded, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 10),
              const Text(
                'BANK ACCOUNT',
                style: TextStyle(color: Colors.white70, fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _mockupRow('Account Holder', details.accountHolderName?.toUpperCase() ?? '—'),
          const SizedBox(height: 12),
          _mockupRow('Account Number', details.accountNumber ?? '—'),
          const SizedBox(height: 12),
          _mockupRow('IFSC Code', details.ifscCode ?? '—'),
        ],
      ),
    );
  }

  Widget _mockupRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(), style: const TextStyle(color: Colors.white54, fontSize: 9, letterSpacing: 1.5)),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: 0.5),
        ),
      ],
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
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Column(
          children: [
            const CircularProgressIndicator(color: Color(0xFF1B5E20)),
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
