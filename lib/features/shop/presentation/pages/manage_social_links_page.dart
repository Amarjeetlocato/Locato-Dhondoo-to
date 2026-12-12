import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:locato/core/theme/app_theme.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/presentation/widgets/shop_social_footer.dart';

class ManageSocialLinksPage extends ConsumerStatefulWidget {
  final String businessId;
  final List<Map<String, String>> initialSocialLinks;

  const ManageSocialLinksPage({
    super.key,
    required this.businessId,
    this.initialSocialLinks = const [],
  });

  @override
  ConsumerState<ManageSocialLinksPage> createState() => _ManageSocialLinksPageState();
}

class _ManageSocialLinksPageState extends ConsumerState<ManageSocialLinksPage> {
  late List<Map<String, String>> _links;
  bool _isSaving = false;
  bool _isLoading = false;

  final List<Map<String, dynamic>> _platforms = [
    {'key': 'youtube', 'name': 'YouTube', 'hint': 'e.g. https://youtube.com/@yourchannel'},
    {'key': 'instagram', 'name': 'Instagram', 'hint': 'e.g. https://instagram.com/yourshop'},
    {'key': 'facebook', 'name': 'Facebook', 'hint': 'e.g. https://facebook.com/yourshop'},
    {'key': 'snapchat', 'name': 'Snapchat', 'hint': 'e.g. https://snapchat.com/add/yourshop'},
    {'key': 'linkedin', 'name': 'LinkedIn', 'hint': 'e.g. https://linkedin.com/in/yourshop'},
    {'key': 'gmail', 'name': 'Gmail / Email', 'hint': 'e.g. mailto:yourshop@gmail.com'},
    {'key': 'whatsapp', 'name': 'WhatsApp', 'hint': 'e.g. https://wa.me/919876543210'},
    {'key': 'website', 'name': 'Website', 'hint': 'e.g. https://yourshopwebsite.com'},
  ];

  @override
  void initState() {
    super.initState();
    _links = widget.initialSocialLinks.map((e) => Map<String, String>.from(e)).toList();
    if (_links.isEmpty && widget.businessId.isNotEmpty) {
      _fetchLiveSocialLinks();
    }
  }

  Future<void> _fetchLiveSocialLinks() async {
    setState(() => _isLoading = true);
    try {
      final dio = ref.read(dioProvider);
      final res = await dio.get('/api/businesses/${widget.businessId}');
      final data = res.data is Map ? (res.data['data'] ?? res.data) : res.data;
      if (data is Map && mounted) {
        final raw = data['socialLinks'] ?? data['social_links'];
        final parsed = parseSocialsList(raw);
        setState(() {
          _links = parsed;
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  static List<Map<String, String>> parseSocialsList(dynamic raw) {
    if (raw == null) return [];
    if (raw is String && raw.trim().isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          return parseSocialsList(decoded);
        }
      } catch (_) {}
    }
    if (raw is List) {
      return raw.map((item) {
        if (item is Map) {
          return {
            'platform': (item['platform'] ?? item['type'] ?? 'website').toString(),
            'url': (item['url'] ?? item['link'] ?? '').toString(),
          };
        }
        return <String, String>{};
      }).where((map) => map['url'] != null && map['url']!.isNotEmpty).toList();
    }
    return [];
  }

  void _addLink() {
    if (_links.length >= 5) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.maxSocialLinksAllowed),
          backgroundColor: AppTheme.warningColor,
        ),
      );
      return;
    }

    setState(() {
      _links.add({'platform': 'instagram', 'url': ''});
    });
  }

  void _removeLink(int index) {
    setState(() {
      _links.removeAt(index);
    });
  }

  Future<void> _saveLinks() async {
    final validLinks = _links.where((l) => (l['url'] ?? '').trim().isNotEmpty).toList();

    setState(() => _isSaving = true);
    try {
      final dio = ref.read(dioProvider);
      final payload = {'socialLinks': jsonEncode(validLinks)};

      await dio.patch('/api/businesses/${widget.businessId}', data: payload);
      ref.invalidate(shopkeeperDashboardControllerProvider);

      if (mounted) {
        setState(() {
          _links = validLinks.map((e) => Map<String, String>.from(e)).toList();
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.socialLinksSavedSuccess),
            backgroundColor: AppTheme.successColor,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        final errText = getDioError(e);
        final is401 = errText.contains('401') || e.toString().contains('401');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(is401
                ? 'Your login session has expired. Please log in again to save changes.'
                : 'Failed to save social links: $errText'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Map<String, dynamic> _getPlatformInfo(String key) {
    return _platforms.firstWhere(
      (p) => p['key'] == key,
      orElse: () => _platforms.last,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Social Media Links', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner Info
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: const Row(
                children: [
                  Icon(Icons.share_rounded, color: Colors.blue, size: 28),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Add up to 5 social media or website links. Official brand logos will be rendered at the footer of your public shop page!',
                      style: TextStyle(fontSize: 12, color: Colors.black87, height: 1.3),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Social Media Links (Max 5)',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                Text(
                  '${_links.length}/5 Added',
                  style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 14),

            if (_links.isEmpty)
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Column(
                    children: [
                      Icon(Icons.link_off_rounded, size: 40, color: Colors.grey),
                      SizedBox(height: 8),
                      Text(
                        'No social media links added yet.\nTap "+ Add Social Link" below to get started!',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _links.length,
                separatorBuilder: (context, index) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final link = _links[index];
                  final platformKey = link['platform'] ?? 'website';
                  final platformInfo = _getPlatformInfo(platformKey);
                  final logoUrl = ShopSocialFooter.getOfficialLogoUrl(platformKey);

                  return Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade300),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.03),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 26,
                              height: 26,
                              child: CachedNetworkImage(
                                imageUrl: logoUrl,
                                fit: BoxFit.contain,
                                placeholder: (context, url) => const CircularProgressIndicator(strokeWidth: 2),
                                errorWidget: (context, url, err) => Icon(ShopSocialFooter.getFallbackIcon(platformKey), size: 20),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: platformKey,
                                  isExpanded: true,
                                  icon: const Icon(Icons.arrow_drop_down),
                                  items: _platforms.map((p) {
                                    final pKey = p['key'] as String;
                                    final pLogo = ShopSocialFooter.getOfficialLogoUrl(pKey);
                                    return DropdownMenuItem<String>(
                                      value: pKey,
                                      child: Row(
                                        children: [
                                          SizedBox(
                                            width: 20,
                                            height: 20,
                                            child: CachedNetworkImage(
                                              imageUrl: pLogo,
                                              fit: BoxFit.contain,
                                              errorWidget: (context, url, err) => Icon(ShopSocialFooter.getFallbackIcon(pKey), size: 16),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Text(p['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (newVal) {
                                    if (newVal != null) {
                                      setState(() {
                                        _links[index]['platform'] = newVal;
                                      });
                                    }
                                  },
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.red),
                              onPressed: () => _removeLink(index),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        AutoSemantics(
                          hint: platformInfo['hint'] as String,
                          isTextField: true,
                          child: TextFormField(
                            initialValue: link['url'],
                            onChanged: (val) {
                              _links[index]['url'] = val.trim();
                            },
                            decoration: InputDecoration(
                              hintText: platformInfo['hint'] as String,
                              hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade400),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                              isDense: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

            const SizedBox(height: 16),

            if (_links.length < 5)
              SizedBox(
                width: double.infinity,
                child: AutoSemantics(
                  label: 'add_social_link_button',
                  isButton: true,
                  child: OutlinedButton.icon(
                    onPressed: _addLink,
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('+ Add Social Link', style: TextStyle(fontWeight: FontWeight.bold)),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ),

            const SizedBox(height: 32),

            // Save Button
            SizedBox(
              width: double.infinity,
              child: AutoSemantics(
                label: 'save_social_links_button',
                isButton: true,
                child: ElevatedButton.icon(
                  onPressed: _isSaving ? null : _saveLinks,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Icon(Icons.check_circle_outline),
                  label: Text(
                    _isSaving ? 'Saving Changes...' : 'SAVE SOCIAL LINKS',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
