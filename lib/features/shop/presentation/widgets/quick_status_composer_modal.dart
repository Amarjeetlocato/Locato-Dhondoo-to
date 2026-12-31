import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

class QuickStatusComposerModal {
  static void show(
    BuildContext context,
    WidgetRef ref, {
    required String shopId,
    String? currentText,
    String? currentImageUrl,
  }) {
    final textCtrl = TextEditingController(text: currentText ?? '');
    Uint8List? selectedImageBytes;
    bool isUploading = false;
    final l10n = context.l10n;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.bolt, color: Colors.orange, size: 24),
                  const SizedBox(width: 8),
                  const Text(
                    'Publish Daily Status / Offer',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const Text(
                'Post today\'s morning offer or location update (Text + Optional Photo). '
                'An animated breathing status ring will highlight your shop logo on nearby customer feeds on Dhondoo To for 24 hours!',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: textCtrl,
                maxLines: 2,
                decoration: const InputDecoration(
                  hintText: 'e.g. Fresh Mangoes available near Pocket A Gate!',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  ElevatedButton.icon(
                    onPressed: () async {
                      try {
                        final picker = ImagePicker();
                        final picked = await picker.pickImage(
                            source: ImageSource.gallery);
                        if (picked != null) {
                          final bytes = await picked.readAsBytes();
                          setModalState(() {
                            selectedImageBytes = bytes;
                          });
                        }
                      } catch (e) {
                        debugPrint(
                            'QuickStatusComposerModal: Error picking image: $e');
                      }
                    },
                    icon: const Icon(Icons.add_a_photo_outlined, size: 18),
                    label: Text(selectedImageBytes != null
                        ? 'Photo Attached ✓'
                        : 'Add Photo'),
                  ),
                  const Spacer(),
                  if (currentText != null && currentText.isNotEmpty)
                    TextButton(
                      onPressed: () async {
                        Navigator.pop(ctx);
                        await ref
                            .read(shopManagementControllerProvider.notifier)
                            .patchShop(
                          shopId: shopId,
                          details: {
                            'dailyStatus': '',
                            'dailyStatusText': '',
                            'dailyStatusImageUrl': '',
                          },
                        );
                      },
                      child: Text(l10n.delete,
                          style: const TextStyle(color: Colors.red)),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade800,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: isUploading
                      ? null
                      : () async {
                          final text = textCtrl.text.trim();
                          if (text.isEmpty && selectedImageBytes == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text(l10n.pleaseEnterStatusOrPhoto)),
                            );
                            return;
                          }

                          setModalState(() => isUploading = true);
                          try {
                            await ref
                                .read(shopManagementControllerProvider.notifier)
                                .patchShop(
                              shopId: shopId,
                              details: {
                                'dailyStatus': text,
                                'dailyStatusText': text,
                                'dailyStatusUpdatedAt':
                                    DateTime.now().toIso8601String(),
                              },
                            );
                            if (ctx.mounted) {
                              Navigator.pop(ctx);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(l10n.dailyStatusPublished)),
                              );
                            }
                          } finally {
                            if (ctx.mounted)
                              setModalState(() => isUploading = false);
                          }
                        },
                  child: Text(isUploading
                      ? '${l10n.pleaseWait}...'
                      : 'Publish Daily Status'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
