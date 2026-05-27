import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A labelled row that shows an extracted field value.
/// Long-press to copy the value to clipboard.
class ResultFieldRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isValid;
  final bool copyable;

  const ResultFieldRow({super.key, required this.label, required this.value, this.isValid = true, this.copyable = false});

  @override
  Widget build(BuildContext context) {
    final isNotFound = value == 'Not found' || value.isEmpty;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Color(0xFF424242)),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onLongPress: copyable && !isNotFound
                  ? () {
                      Clipboard.setData(ClipboardData(text: value));
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$label copied'), duration: const Duration(seconds: 1)));
                    }
                  : null,
              child: Text(
                value.isEmpty ? 'Not found' : value,
                style: TextStyle(
                  fontSize: 13,
                  color: isNotFound
                      ? Colors.grey.shade500
                      : isValid
                      ? const Color(0xFF1B5E20)
                      : const Color(0xFFB71C1C),
                  fontWeight: isNotFound ? FontWeight.normal : FontWeight.w500,
                ),
              ),
            ),
          ),
          if (copyable && !isNotFound) const Icon(Icons.copy_rounded, size: 14, color: Colors.grey),
        ],
      ),
    );
  }
}
