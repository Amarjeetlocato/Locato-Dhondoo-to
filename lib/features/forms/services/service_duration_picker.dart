import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

/// Interactive Clock & Stopwatch Duration Selector for Services
class ServiceDurationPicker extends StatefulWidget {
  final String currentDuration;
  final ValueChanged<String> onDurationChanged;

  const ServiceDurationPicker({
    super.key,
    required this.currentDuration,
    required this.onDurationChanged,
  });

  @override
  State<ServiceDurationPicker> createState() => _ServiceDurationPickerState();
}

class _ServiceDurationPickerState extends State<ServiceDurationPicker> {
  static const List<String> _presetDurations = [
    '15 Mins',
    '30 Mins',
    '45 Mins',
    '1 Hour',
    '1.5 Hours',
    '2 Hours',
    '3 Hours',
    'Half Day (4 Hours)',
    'Full Day (8 Hours)',
  ];

  int _selectedHours = 1;
  int _selectedMinutes = 0;

  @override
  void initState() {
    super.initState();
    _parseDuration(widget.currentDuration);
  }

  void _parseDuration(String durationStr) {
    if (durationStr.contains('Hour')) {
      final parts = durationStr.split(' ');
      final hrs = double.tryParse(parts.first) ?? 1.0;
      _selectedHours = hrs.toInt();
      _selectedMinutes = ((hrs - _selectedHours) * 60).round();
    } else if (durationStr.contains('Min')) {
      final parts = durationStr.split(' ');
      _selectedHours = 0;
      _selectedMinutes = int.tryParse(parts.first) ?? 30;
    }
  }

  void _showCustomClockDialog() {
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: [
              const Icon(Icons.timer_outlined, color: Colors.teal),
              const SizedBox(width: 8),
              Text(context.l10n.customDurationClock,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(context.l10n.setCustomTimeRequired,
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Hours Column
                  Column(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.keyboard_arrow_up),
                        onPressed: () => setDialogState(() {
                          if (_selectedHours < 24) _selectedHours++;
                        }),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.teal.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.teal),
                        ),
                        child: Text(
                          '${_selectedHours}h',
                          style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.teal),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.keyboard_arrow_down),
                        onPressed: () => setDialogState(() {
                          if (_selectedHours > 0) _selectedHours--;
                        }),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  const Text(':',
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 16),

                  // Minutes Column
                  Column(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.keyboard_arrow_up),
                        onPressed: () => setDialogState(() {
                          _selectedMinutes = (_selectedMinutes + 15) % 60;
                        }),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.teal.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.teal),
                        ),
                        child: Text(
                          '${_selectedMinutes}m',
                          style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.teal),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.keyboard_arrow_down),
                        onPressed: () => setDialogState(() {
                          _selectedMinutes = (_selectedMinutes - 15 + 60) % 60;
                        }),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(context.l10n.cancel),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal, foregroundColor: Colors.white),
              onPressed: () {
                Navigator.pop(ctx);
                String formatted = '';
                if (_selectedHours > 0 && _selectedMinutes > 0) {
                  formatted = '$_selectedHours Hours $_selectedMinutes Mins';
                } else if (_selectedHours > 0) {
                  formatted =
                      '$_selectedHours ${_selectedHours == 1 ? 'Hour' : 'Hours'}';
                } else {
                  formatted = '$_selectedMinutes Mins';
                }
                widget.onDurationChanged(formatted);
              },
              child: Text(context.l10n.setDuration),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.15)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.access_time_filled_rounded,
                  color: Colors.teal, size: 20),
              const SizedBox(width: 8),
              Text(
                'Service Duration (Clock Selector)',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: _showCustomClockDialog,
                icon: const Icon(Icons.tune_rounded, size: 14),
                label:
                    const Text('Custom Clock', style: TextStyle(fontSize: 11)),
                style: TextButton.styleFrom(foregroundColor: Colors.teal),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Active Selected Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.teal.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.teal.shade300),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.timer, size: 16, color: Colors.teal),
                const SizedBox(width: 6),
                Text(
                  'Duration: ${widget.currentDuration}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Preset Chips Horizontal Tray
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: _presetDurations.map((duration) {
              final isSelected = widget.currentDuration == duration;
              return ChoiceChip(
                avatar: const Icon(Icons.schedule, size: 14),
                label: Text(duration, style: const TextStyle(fontSize: 11)),
                selected: isSelected,
                selectedColor: Colors.teal.shade100,
                onSelected: (_) => widget.onDurationChanged(duration),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
