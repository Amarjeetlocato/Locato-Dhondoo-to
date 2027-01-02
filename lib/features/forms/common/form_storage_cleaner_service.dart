import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:locato/core/services/media_service.dart';

/// Service responsible for:
/// 1. Auto-saving form state & drafts locally to prevent data loss.
/// 2. Cleaning up uploaded media files from Cloudflare R2 / Cloudinary when a form is discarded or cancelled.
/// 3. Cleaning temporary local device files to free up disk space.
class FormStorageCleanerService {
  final Ref _ref;
  static const String _draftPrefix = 'locato_form_draft_';
  static const String _r2TrackerPrefix = 'locato_form_r2_urls_';

  FormStorageCleanerService(this._ref);

  // ---------------------------------------------------------------------------
  // 💾 1. LOCAL DRAFT AUTO-SAVER
  // ---------------------------------------------------------------------------

  /// Saves form field data locally as a JSON draft.
  Future<void> saveFormDraft({
    required String formId,
    required Map<String, dynamic> data,
    List<String>? uploadedR2Urls,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String jsonStr = jsonEncode(data);
      await prefs.setString('$_draftPrefix$formId', jsonStr);

      if (uploadedR2Urls != null && uploadedR2Urls.isNotEmpty) {
        await prefs.setStringList('$_r2TrackerPrefix$formId', uploadedR2Urls);
      }
      debugPrint('💾 [FormSaver] Saved local draft for form: $formId');
    } catch (e) {
      debugPrint('⚠️ [FormSaver] Error saving local draft: $e');
    }
  }

  /// Loads locally saved form draft if available.
  Future<Map<String, dynamic>?> loadFormDraft(String formId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? jsonStr = prefs.getString('$_draftPrefix$formId');
      if (jsonStr != null && jsonStr.isNotEmpty) {
        final Map<String, dynamic> decoded = jsonDecode(jsonStr);
        debugPrint('📂 [FormSaver] Loaded local draft for form: $formId');
        return decoded;
      }
    } catch (e) {
      debugPrint('⚠️ [FormSaver] Error loading local draft: $e');
    }
    return null;
  }

  /// Gets list of tracked R2 / Cloudinary uploaded URLs for this draft.
  Future<List<String>> getTrackedUploadedUrls(String formId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getStringList('$_r2TrackerPrefix$formId') ?? [];
    } catch (_) {
      return [];
    }
  }

  /// Clears local draft & tracked URL records upon successful form submit.
  Future<void> clearFormDraft(String formId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('$_draftPrefix$formId');
      await prefs.remove('$_r2TrackerPrefix$formId');
      debugPrint('🧹 [FormSaver] Cleared draft records for form: $formId');
    } catch (e) {
      debugPrint('⚠️ [FormSaver] Error clearing draft: $e');
    }
  }

  /// Clears all local form draft keys across all form types on app version update.
  static Future<void> clearAllFormDrafts() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final keys = prefs.getKeys();
      for (final key in keys) {
        if (key.startsWith(_draftPrefix) || key.startsWith(_r2TrackerPrefix)) {
          await prefs.remove(key);
        }
      }
      debugPrint('🧹 [FormSaver] Cleared all local form draft keys');
    } catch (e) {
      debugPrint('⚠️ [FormSaver] Error clearing form drafts: $e');
    }
  }

  // ---------------------------------------------------------------------------
  // 🧹 2. R2 / CLOUDINARY REMOTE FILE CLEANER
  // ---------------------------------------------------------------------------

  /// Deletes a specific media file from Cloudflare R2 / Cloudinary bucket storage.
  Future<bool> deleteR2MediaFile(String mediaUrlOrKey) async {
    if (mediaUrlOrKey.trim().isEmpty) return false;
    try {
      final mediaService = _ref.read(mediaServiceProvider);
      final bool success = await mediaService.deleteMedia(mediaUrlOrKey);
      if (success) {
        debugPrint(
            '🗑️ [FormCleaner] Successfully deleted R2/Cloudinary file: $mediaUrlOrKey');
      } else {
        debugPrint(
            '⚠️ [FormCleaner] Failed to delete R2/Cloudinary file: $mediaUrlOrKey');
      }
      return success;
    } catch (e) {
      debugPrint('❌ [FormCleaner] Error deleting R2 file: $e');
      return false;
    }
  }

  /// Cleans up multiple uploaded media files from Cloudflare R2 / Cloudinary when a form is discarded.
  Future<void> cleanupUnsavedR2MediaFiles(List<String> mediaUrls) async {
    if (mediaUrls.isEmpty) return;
    debugPrint(
        '🧹 [FormCleaner] Cleaning up ${mediaUrls.length} unsaved R2/Cloudinary uploads...');

    for (final url in mediaUrls) {
      if (url.isNotEmpty) {
        await deleteR2MediaFile(url);
      }
    }
  }

  /// Discards a form: deletes all tracked remote R2 uploads and clears local draft storage.
  Future<void> discardFormAndCleanStorage(String formId,
      {List<String>? currentMediaUrls}) async {
    try {
      final trackedUrls = await getTrackedUploadedUrls(formId);
      final allUrlsToDelete =
          <String>{...trackedUrls, ...?currentMediaUrls}.toList();

      await cleanupUnsavedR2MediaFiles(allUrlsToDelete);
      await clearFormDraft(formId);
      debugPrint(
          '✨ [FormCleaner] Form $formId completely discarded and cleaned up.');
    } catch (e) {
      debugPrint('⚠️ [FormCleaner] Error during form discard cleanup: $e');
    }
  }

  // ---------------------------------------------------------------------------
  // 🗑️ 3. LOCAL CACHE FILE CLEANER
  // ---------------------------------------------------------------------------

  /// Safely deletes temporary local image/video files from phone storage cache.
  Future<void> cleanupLocalTempFiles(List<String> localFilePaths) async {
    if (kIsWeb) return; // Web uses in-memory Blobs

    for (final path in localFilePaths) {
      try {
        if (path.isEmpty) continue;
        final file = File(path);
        if (await file.exists()) {
          await file.delete();
          debugPrint('🗑️ [FormCleaner] Deleted temp local file: $path');
        }
      } catch (e) {
        debugPrint('⚠️ [FormCleaner] Failed to delete temp file ($path): $e');
      }
    }
  }
}

/// Riverpod provider for FormStorageCleanerService
final formStorageCleanerServiceProvider =
    Provider<FormStorageCleanerService>((ref) {
  return FormStorageCleanerService(ref);
});
