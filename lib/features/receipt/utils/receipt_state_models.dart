import 'package:flutter/material.dart';

class EditableItemRow {
  final String productId;
  final String? imageSnapshot;
  final TextEditingController nameCtrl;
  final TextEditingController priceCtrl;
  int quantity;

  EditableItemRow({
    required this.productId,
    this.imageSnapshot,
    required String name,
    required String price,
    required this.quantity,
  })  : nameCtrl = TextEditingController(text: name),
        priceCtrl = TextEditingController(text: price);

  double get price => double.tryParse(priceCtrl.text.trim()) ?? 0.0;
  double get totalPrice => price * quantity;

  Map<String, dynamic> toPayload() => {
        'productId': productId,
        if (imageSnapshot != null && imageSnapshot!.isNotEmpty)
          'imageSnapshot': imageSnapshot,
        'productNameSnapshot': nameCtrl.text.trim(),
        'priceSnapshot': price,
        'quantity': quantity,
        'totalPrice': totalPrice,
      };

  void dispose() {
    nameCtrl.dispose();
    priceCtrl.dispose();
  }
}

class ReceiptHelpers {
  static String cleanString(String? value) {
    if (value == null) return '';
    final trimmed = value.trim();
    if (trimmed.isEmpty ||
        trimmed.toLowerCase() == 'null' ||
        trimmed.toLowerCase() == 'undefined') {
      return '';
    }
    return trimmed;
  }

  static String firstNonEmpty(List<dynamic> candidates) {
    for (final c in candidates) {
      final cleaned = cleanString(c?.toString());
      if (cleaned.isNotEmpty) return cleaned;
    }
    return '';
  }

  static String formatNumber(double val) {
    return val.truncateToDouble() == val
        ? val.toInt().toString()
        : val.toStringAsFixed(2);
  }

  static String extractMeta(String note, String key) {
    for (final line in note.split('\n')) {
      if (line.startsWith(key)) {
        return line.replaceFirst(key, '').trim();
      }
    }
    return '';
  }

  static String extractExtraNote(String note) {
    final lines = <String>[];
    for (final line in note.split('\n')) {
      final trimmed = line.trim();
      if (trimmed.isEmpty || trimmed.startsWith('Name:')) continue;
      if (trimmed.startsWith('Note:')) {
        final cleaned = trimmed.replaceFirst('Note:', '').trim();
        if (cleaned.isNotEmpty) lines.add(cleaned);
      } else {
        lines.add(trimmed);
      }
    }
    return lines.join('\n');
  }

  static String numberToWords(double amount) {
    final int value = amount.round();
    if (value <= 0) return 'Zero Rupees Only';

    const units = [
      '',
      'One',
      'Two',
      'Three',
      'Four',
      'Five',
      'Six',
      'Seven',
      'Eight',
      'Nine',
      'Ten',
      'Eleven',
      'Twelve',
      'Thirteen',
      'Fourteen',
      'Fifteen',
      'Sixteen',
      'Seventeen',
      'Eighteen',
      'Nineteen',
    ];
    const tens = [
      '',
      '',
      'Twenty',
      'Thirty',
      'Forty',
      'Fifty',
      'Sixty',
      'Seventy',
      'Eighty',
      'Ninety',
    ];

    String convertUnderThousand(int n) {
      if (n == 0) return '';
      if (n < 20) return units[n];
      if (n < 100) return '${tens[n ~/ 10]} ${units[n % 10]}'.trim();
      return '${units[n ~/ 100]} Hundred ${convertUnderThousand(n % 100)}'
          .trim();
    }

    String convertIndian(int n) {
      if (n == 0) return '';
      final parts = <String>[];
      final crore = n ~/ 10000000;
      n %= 10000000;
      final lakh = n ~/ 100000;
      n %= 100000;
      final thousand = n ~/ 1000;
      n %= 1000;
      if (crore > 0) parts.add('${convertIndian(crore)} Crore');
      if (lakh > 0) parts.add('${convertUnderThousand(lakh)} Lakh');
      if (thousand > 0) parts.add('${convertUnderThousand(thousand)} Thousand');
      if (n > 0) parts.add(convertUnderThousand(n));
      return parts.join(' ').trim();
    }

    return '${convertIndian(value)} Rupees Only';
  }
}
