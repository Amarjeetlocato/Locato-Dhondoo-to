import '../../domain/entities/shopping_list_item.dart';
import 'package:uuid/uuid.dart';

class ListParserService {
  static const _uuid = Uuid();

  // Mock translation map
  static const Map<String, String> _translationMap = {
    'दूध': 'Milk',
    'चीनी': 'Sugar',
    'प्याज': 'Onion',
    'आलू': 'Potato',
    'দুধ': 'Milk',
    'பால்': 'Milk',
  };

  List<ShoppingListItem> parseText(String text) {
    final List<ShoppingListItem> items = [];
    final lines = text.split('\n');

    for (var line in lines) {
      String processedLine = line.trim();
      if (processedLine.isEmpty) continue;

      // 1. Translate known items (Hindi to English)
      for (var entry in _translationMap.entries) {
        if (processedLine.contains(entry.key)) {
          processedLine = processedLine.replaceAll(entry.key, entry.value);
        }
      }

      // 2. Refined Regex to handle noise and different patterns
      // Matches numbers like: 2, 2.5, 500, etc.
      final qtyRegExp = RegExp(r'(\d+\.?\d*)');
      final qtyMatch = qtyRegExp.firstMatch(processedLine);

      String name;
      double qty = 1.0;
      String unit = 'pcs';

      if (qtyMatch != null) {
        qty = double.tryParse(qtyMatch.group(1)!) ?? 1.0;

        // Check for unit right after the quantity
        final unitPart = processedLine.substring(qtyMatch.end).trim();
        final unitRegExp = RegExp(
            r'^(kg|gm|g|ml|l|ltr|pcs|pack|packet|bundle|dozen|pkt)\b',
            caseSensitive: false);
        final unitMatch = unitRegExp.firstMatch(unitPart);

        if (unitMatch != null) {
          unit = unitMatch.group(1)!.toLowerCase();
        }

        // Name is the rest of the string, excluding qty and unit
        name = processedLine.replaceFirst(qtyMatch.group(1)!, '');
        if (unitMatch != null) {
          name = name.replaceFirst(unitMatch.group(1)!, '');
        }
      } else {
        name = processedLine;
      }

      // Cleanup name: remove special chars often picked up by OCR (*, -, ., ,, bullet points)
      name = name.replaceAll(RegExp(r'[*\-\.\,•°]'), ' ').trim();
      // Remove multiple spaces
      name = name.replaceAll(RegExp(r'\s+'), ' ');

      if (name.isNotEmpty && name.length > 1) {
        // Ignore single character noise
        items.add(ShoppingListItem(
          id: _uuid.v4(),
          name: name,
          quantity: qty,
          unit: unit,
        ));
      }
    }

    return items;
  }
}
