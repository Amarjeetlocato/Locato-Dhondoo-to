import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class ReceiptActionButtons extends StatelessWidget {
  final bool isOwner;
  final bool isEditMode;
  final bool isSaving;
  final VoidCallback onEditPressed;
  final VoidCallback onSharePressed;
  final VoidCallback onCancelEdit;
  final VoidCallback onSaveEdit;

  const ReceiptActionButtons({
    super.key,
    required this.isOwner,
    required this.isEditMode,
    required this.isSaving,
    required this.onEditPressed,
    required this.onSharePressed,
    required this.onCancelEdit,
    required this.onSaveEdit,
  });

  @override
  Widget build(BuildContext context) {
    if (isEditMode) {
      return Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: isSaving ? null : onCancelEdit,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(
                context.l10n.cancel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 2,
            child: ElevatedButton.icon(
              onPressed: isSaving ? null : onSaveEdit,
              icon: isSaving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.save),
              label: Text(
                isSaving ? 'Updating...' : context.l10n.saveAndUpdateReceipt,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      );
    }

    return Column(
      children: [
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: onSharePressed,
            icon: const Icon(Icons.download_rounded),
            label: Text(
              context.l10n.shareDownloadReceiptBtn,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
