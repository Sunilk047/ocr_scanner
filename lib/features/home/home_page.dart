import 'package:flutter/material.dart';
import '../card_scanner/screens/card_scan_page.dart';
import '../passbook_scanner/screens/passbook_scan_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('OCR Document Scanner')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Text(
                'Choose Scanner',
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold, color: const Color(0xFF1A237E)),
              ),
              const SizedBox(height: 6),
              Text('Scan a card or bank document to extract details.', style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey.shade600)),
              const SizedBox(height: 28),
              _ScannerTile(
                title: 'Card Scanner',
                subtitle: 'Scan credit or debit cards\nExtracts number, expiry & name',
                icon: Icons.credit_card_rounded,
                gradient: const LinearGradient(colors: [Color(0xFF1A237E), Color(0xFF3949AB)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CardScanPage())),
              ),
              const SizedBox(height: 16),
              _ScannerTile(
                title: 'Passbook Scanner',
                subtitle: 'Scan bank passbooks & documents\nExtracts account no, IFSC & name',
                icon: Icons.account_balance_rounded,
                gradient: const LinearGradient(colors: [Color(0xFF1B5E20), Color(0xFF388E3C)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PassbookScanPage())),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ScannerTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Gradient gradient;
  final VoidCallback onTap;

  const _ScannerTile({required this.title, required this.subtitle, required this.icon, required this.gradient, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 12, offset: const Offset(0, 4))],
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(14)),
                  child: Icon(icon, color: Colors.white, size: 30),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 13, height: 1.4)),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios_rounded, color: Colors.white.withOpacity(0.7), size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
