import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/error/error_translator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/report.dart';
import '../controllers/social_controller.dart';

class ReportBottomSheet extends ConsumerStatefulWidget {
  final ReportTargetType targetType;
  final String targetId;

  const ReportBottomSheet({
    super.key,
    required this.targetType,
    required this.targetId,
  });

  static void show(BuildContext context, ReportTargetType type, String id) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => ReportBottomSheet(targetType: type, targetId: id),
    );
  }

  @override
  ConsumerState<ReportBottomSheet> createState() => _ReportBottomSheetState();
}

class _ReportBottomSheetState extends ConsumerState<ReportBottomSheet> {
  ReportReason? _selectedReason;
  final _descriptionController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (_selectedReason == null) return;
    
    setState(() => _isSubmitting = true);
    
    final error = await ref.read(socialControllerProvider).submitReport(
      targetType: widget.targetType,
      targetId: widget.targetId,
      reason: _selectedReason!,
      description: _descriptionController.text.trim(),
    );
    
    if (mounted) {
      setState(() => _isSubmitting = false);
      if (error == null) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.reportSubmittedSuccessfully)),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(ErrorTranslator.translate(context, error))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20,
        right: 20,
        top: 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.reportContent,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.whyReporting,
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: ReportReason.values.length,
              itemBuilder: (context, index) {
                final reason = ReportReason.values[index];
                return RadioListTile<ReportReason>(
                  title: Text(_getLocalizedReason(context, reason)),
                  value: reason,
                  groupValue: _selectedReason,
                  onChanged: (value) => setState(() => _selectedReason = value),
                  contentPadding: EdgeInsets.zero,
                  activeColor: Colors.black,
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _descriptionController,
            decoration: InputDecoration(
              hintText: l10n.additionalDetailsOptional,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.black),
              ),
            ),
            maxLines: 3,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _selectedReason == null || _isSubmitting ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              ),
              child: _isSubmitting
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                    )
                  : Text(l10n.submitReport, style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  String _getLocalizedReason(BuildContext context, ReportReason reason) {
    final l10n = context.l10n;
    switch (reason) {
      case ReportReason.SPAM: return l10n.reasonSpam;
      case ReportReason.FAKE_INFORMATION: return l10n.reasonFakeInfo;
      case ReportReason.HARASSMENT: return l10n.reasonHarassment;
      case ReportReason.ABUSE: return l10n.reasonAbuse;
      case ReportReason.COPYRIGHT: return l10n.reasonCopyright;
      case ReportReason.ADULT_CONTENT: return l10n.reasonAdultContent;
      case ReportReason.VIOLENCE: return l10n.reasonViolence;
      case ReportReason.OTHER: return l10n.reasonOther;
    }
  }
}
