import 'package:flutter/material.dart';
import 'package:locato/features/forms/reels/reel_templates.dart';

/// Step 2 Component: Quick Templates, Reel Title, Caption & Hashtags
class ReelStepCaption extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController captionController;
  final ValueChanged<ReelTemplateItem> onApplyTemplate;
  final ValueChanged<String> onAddHashtag;
  final VoidCallback onBackStep;
  final VoidCallback onNextStep;

  const ReelStepCaption({
    super.key,
    required this.titleController,
    required this.captionController,
    required this.onApplyTemplate,
    required this.onAddHashtag,
    required this.onBackStep,
    required this.onNextStep,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '1-Tap Quick Templates',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          // Horizontal Template Presets Tray
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: ReelTemplates.templates.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final t = ReelTemplates.templates[index];
                return ActionChip(
                  avatar: Text(t.iconEmoji),
                  label: Text(t.title),
                  onPressed: () => onApplyTemplate(t),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          // Reel Title Input
          TextFormField(
            controller: titleController,
            maxLength: 150,
            decoration: const InputDecoration(
              labelText: 'Reel Title *',
              hintText: 'Enter title...',
              border: OutlineInputBorder(),
            ),
            validator: (v) => (v == null || v.trim().length < 2)
                ? 'Title must be at least 2 characters'
                : null,
          ),
          const SizedBox(height: 12),

          // Reel Caption & Description Input
          TextFormField(
            controller: captionController,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Caption & Description *',
              hintText: 'Write caption...',
              border: OutlineInputBorder(),
            ),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Caption is required' : null,
          ),
          const SizedBox(height: 12),

          // Trending Hashtag Chips
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: ReelTemplates.trendingHashtags.map((tag) {
              final isSelected = captionController.text.contains(tag);
              return ChoiceChip(
                label: Text(tag, style: const TextStyle(fontSize: 11)),
                selected: isSelected,
                onSelected: (_) => onAddHashtag(tag),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),

          // Navigation Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: onBackStep,
                  child: const Text('Back'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: onNextStep,
                  child: const Text('Next: Tag & Review'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
