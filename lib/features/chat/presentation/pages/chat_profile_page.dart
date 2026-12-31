import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_helpers.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';
import 'package:locato/features/social/domain/entities/report.dart';
import 'package:locato/features/social/presentation/widgets/report_bottom_sheet.dart';
import 'package:flutter/services.dart';
import 'package:locato/core/utils/navigation_launcher.dart';
import 'package:share_plus/share_plus.dart';
import 'package:locato/l10n/app_localizations.dart';

// State provider for muted chats
final mutedChatsProvider =
    NotifierProvider<MutedChatsNotifier, Set<String>>(MutedChatsNotifier.new);

class MutedChatsNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => {};

  void toggle(String id) {
    if (state.contains(id)) {
      state = {...state}..remove(id);
    } else {
      state = {...state, id};
    }
  }

  bool isMuted(String id) => state.contains(id);
}

// State provider for blocked users
final blockedUsersProvider =
    NotifierProvider<BlockedUsersNotifier, Set<String>>(
        BlockedUsersNotifier.new);

class BlockedUsersNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => {};

  void toggle(String id) {
    if (state.contains(id)) {
      state = {...state}..remove(id);
    } else {
      state = {...state, id};
    }
  }

  bool isBlocked(String id) => state.contains(id);
}

class ChatProfilePage extends ConsumerWidget {
  final String userId;
  final String? name;
  final String? imageUrl;

  const ChatProfilePage({
    super.key,
    required this.userId,
    this.name,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 🎯 UNIVERSAL RESOLVER: Gets all info (Phone, Location, Name, Shop vs User)
    final profileAsync = ref.watch(resolvedProfileProvider(userId));

    return profileAsync.when(
      data: (profile) => _buildScaffold(context, ref, profile),
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (err, _) => _buildScaffold(context, ref,
          {'id': userId, 'name': name ?? userId, 'image': imageUrl ?? ''}),
    );
  }

  Widget _buildScaffold(
      BuildContext context, WidgetRef ref, Map<String, dynamic> profile) {
    final l10n = AppLocalizations.of(context)!;
    final displayName = profile['name'] ?? name ?? userId;
    final displayImage = profile['image'] ?? imageUrl ?? '';
    final rawPhone = profile['phone']?.toString() ?? '';
    final cleanPhone = NavigationLauncher.cleanPhoneNumber(rawPhone);
    final lat = profile['latitude'];
    final lon = profile['longitude'];
    final address = profile['address'] ?? '';
    final description = profile['description'] ?? '';

    final targetId = profile['id']?.toString() ?? userId;
    final shopId = profile['shopId']?.toString();
    final cachedShop =
        ref.watch(resolvedShopProfileProvider(shopId ?? targetId)).value;
    final bannerUrl = profile['bannerUrl'] ?? cachedShop?['bannerUrl'];
    final hasBanner =
        bannerUrl != null && bannerUrl.toString().trim().isNotEmpty;
    final isShop = profile['isShop'] == true || shopId != null;

    final mutedChats = ref.watch(mutedChatsProvider);
    final isMuted = mutedChats.contains(userId) ||
        (shopId != null && mutedChats.contains(shopId));

    final blockedUsers = ref.watch(blockedUsersProvider);
    final isBlocked = blockedUsers.contains(userId) ||
        (shopId != null && blockedUsers.contains(shopId));

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => context.pop(),
        ),
        title: Text(l10n.contactInfo,
            style: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top Profile Card (with Banner & Logo support)
            Container(
              color: Colors.white,
              width: double.infinity,
              padding: hasBanner
                  ? const EdgeInsets.only(bottom: 24)
                  : const EdgeInsets.symmetric(vertical: 24),
              child: Column(
                children: [
                  if (hasBanner)
                    Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.bottomCenter,
                      children: [
                        AspectRatio(
                          aspectRatio: 16 / 9,
                          child: Container(
                            width: double.infinity,
                            color: Colors.grey[200],
                            child: CommonNetworkImage(
                              imageUrl: bannerUrl,
                              fit: BoxFit.cover,
                              placeholderAsset:
                                  'assets/images/default_banner.png',
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: -46,
                          child: Hero(
                            tag: 'profile_${profile['id']}',
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border:
                                    Border.all(color: Colors.white, width: 4),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.15),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: VerifiedBadgeAvatar(
                                logoUrl: displayImage,
                                radius: 50,
                                shopId: targetId,
                                shopName: displayName,
                                isVerified: profile['isVerified'] == true,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  else
                    Hero(
                      tag: 'profile_${profile['id']}',
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.12),
                              blurRadius: 16,
                              spreadRadius: 2,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: VerifiedBadgeAvatar(
                          logoUrl: displayImage,
                          radius: 64,
                          shopId: targetId,
                          shopName: displayName,
                          isVerified: profile['isVerified'] == true,
                        ),
                      ),
                    ),
                  SizedBox(height: hasBanner ? 54 : 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(
                          displayName,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (profile['isVerified'] == true) ...[
                        const SizedBox(width: 6),
                        const Icon(Icons.verified,
                            color: Colors.blue, size: 20),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  if (cleanPhone.isNotEmpty)
                    Text(
                      cleanPhone,
                      style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                          fontWeight: FontWeight.w500),
                    ),
                  const SizedBox(height: 24),

                  // Action Buttons Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      if (isShop)
                        _buildActionButton(
                          context,
                          icon: Icons.storefront_outlined,
                          label: l10n.shop,
                          onTap: () =>
                              AppNav.toShop(context, shopId ?? targetId),
                        ),
                      _buildActionButton(
                        context,
                        icon: Icons.call,
                        label: l10n.call,
                        onTap: () async {
                          if (cleanPhone.isNotEmpty) {
                            final ok = await NavigationLauncher.makePhoneCall(
                                cleanPhone);
                            if (!ok) {
                              await Clipboard.setData(
                                  ClipboardData(text: cleanPhone));
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(l10n
                                          .copiedPhoneClipboard(cleanPhone))),
                                );
                              }
                            }
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(l10n.noData)),
                            );
                          }
                        },
                      ),
                      _buildActionButton(
                        context,
                        icon: Icons.directions,
                        label: l10n.direction,
                        onTap: () {
                          final num? pLat = lat is num
                              ? lat
                              : double.tryParse(lat?.toString() ?? '');
                          final num? pLon = lon is num
                              ? lon
                              : double.tryParse(lon?.toString() ?? '');
                          NavigationLauncher.navigateToDestination(
                            latitude: pLat?.toDouble() ?? 0.0,
                            longitude: pLon?.toDouble() ?? 0.0,
                            name: displayName,
                            address: address,
                          );
                        },
                      ),
                      _buildActionButton(
                        context,
                        icon: Icons.share,
                        label: l10n.share,
                        onTap: () {
                          Share.share(
                              l10n.shareProfileText(displayName, userId));
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // About Section (Shop Info)
            if (address.isNotEmpty ||
                description.isNotEmpty ||
                cleanPhone.isNotEmpty)
              Container(
                color: Colors.white,
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.about,
                        style: const TextStyle(
                            color: Color(0xFF075E54),
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    if (description.isNotEmpty)
                      Text(description, style: const TextStyle(fontSize: 16)),
                    if (cleanPhone.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Row(
                          children: [
                            const Icon(Icons.phone_outlined,
                                size: 18, color: Color(0xFF075E54)),
                            const SizedBox(width: 8),
                            Expanded(
                              child: InkWell(
                                onTap: () => NavigationLauncher.makePhoneCall(
                                    cleanPhone),
                                child: Text(
                                  cleanPhone,
                                  style: const TextStyle(
                                    color: Colors.black87,
                                    fontWeight: FontWeight.w600,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.copy,
                                  size: 16, color: Colors.grey),
                              tooltip: l10n.copyPhone,
                              onPressed: () {
                                Clipboard.setData(
                                    ClipboardData(text: cleanPhone));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(l10n
                                          .copiedPhoneClipboard(cleanPhone))),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    if (address.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: InkWell(
                          onTap: () {
                            final num? pLat = lat is num
                                ? lat
                                : double.tryParse(lat?.toString() ?? '');
                            final num? pLon = lon is num
                                ? lon
                                : double.tryParse(lon?.toString() ?? '');
                            NavigationLauncher.navigateToDestination(
                              latitude: pLat?.toDouble() ?? 0.0,
                              longitude: pLon?.toDouble() ?? 0.0,
                              name: displayName,
                              address: address,
                            );
                          },
                          child: Row(
                            children: [
                              const Icon(Icons.location_on_outlined,
                                  size: 18, color: Color(0xFF075E54)),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  address,
                                  style: const TextStyle(
                                    color: Colors.black87,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                              const Icon(Icons.directions,
                                  size: 18, color: Color(0xFF075E54)),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),

            const SizedBox(height: 12),

            // Settings Section
            Material(
              color: Colors.white,
              child: Column(
                children: [
                  _buildSettingTile(
                    icon: isMuted
                        ? Icons.notifications_off
                        : Icons.notifications_none,
                    title: isMuted
                        ? l10n.muteNotificationsEnabled(displayName)
                        : l10n.muteNotifications,
                    trailing: Switch.adaptive(
                      value: isMuted,
                      onChanged: (val) {
                        ref.read(mutedChatsProvider.notifier).toggle(userId);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(val
                                ? l10n.muteNotificationsEnabled(displayName)
                                : l10n.muteNotificationsDisabled(displayName)),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                    onTap: () {
                      ref.read(mutedChatsProvider.notifier).toggle(userId);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(!isMuted
                              ? l10n.muteNotificationsEnabled(displayName)
                              : l10n.muteNotificationsDisabled(displayName)),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                  _buildSettingTile(
                    icon: Icons.collections_outlined,
                    title: l10n.mediaLinksDocs,
                    onTap: () {
                      context.push('/chat/detail/$userId');
                    },
                  ),
                  _buildSettingTile(
                    icon: Icons.star_outline,
                    title: l10n.starredMessages,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.noDataFound)),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Privacy Actions Section
            Material(
              color: Colors.white,
              child: Column(
                children: [
                  _buildSettingTile(
                    icon: Icons.block,
                    title: isBlocked
                        ? l10n.unblockUser(displayName)
                        : '${l10n.blockUser} $displayName',
                    color: isBlocked ? Colors.grey[700] : Colors.red,
                    onTap: () => _toggleBlock(
                        context, ref, userId, displayName, isBlocked, l10n),
                  ),
                  _buildSettingTile(
                    icon: Icons.report_problem_outlined,
                    title: l10n.reportUser,
                    color: Colors.red,
                    onTap: () => ReportBottomSheet.show(
                        context, ref, ReportTargetType.USER, userId),
                  ),
                  _buildSettingTile(
                    icon: Icons.delete_outline,
                    title: l10n.deleteChat,
                    color: Colors.red,
                    onTap: () => _confirmDeleteChat(context, ref, userId, l10n),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context,
      {required IconData icon,
      required String label,
      required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 80,
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFF075E54), size: 28),
            const SizedBox(height: 8),
            Text(label,
                style: const TextStyle(color: Color(0xFF075E54), fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? color,
    Widget? trailing,
  }) {
    return ListTile(
      leading: Icon(icon, color: color ?? Colors.black54),
      title: Text(title,
          style: TextStyle(color: color ?? Colors.black87, fontSize: 16)),
      trailing: trailing,
      onTap: onTap,
    );
  }

  void _toggleBlock(
    BuildContext context,
    WidgetRef ref,
    String targetUserId,
    String targetName,
    bool isCurrentlyBlocked,
    AppLocalizations l10n,
  ) {
    if (isCurrentlyBlocked) {
      ref.read(blockedUsersProvider.notifier).toggle(targetUserId);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.unblockedUser(targetName))),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l10n.blockUserQuestion(targetName)),
        content: Text(l10n.blockedContactsNotice),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c), child: Text(l10n.cancel)),
          TextButton(
            onPressed: () {
              Navigator.pop(c);
              ref.read(blockedUsersProvider.notifier).toggle(targetUserId);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.blockedUser(targetName))),
              );
            },
            child:
                Text(l10n.blockUser, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteChat(
    BuildContext context,
    WidgetRef ref,
    String targetUserId,
    AppLocalizations l10n,
  ) {
    showDialog(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l10n.deleteChat),
        content: Text(l10n.deleteChatConfirm),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c), child: Text(l10n.cancel)),
          TextButton(
            onPressed: () async {
              Navigator.pop(c);
              await ref
                  .read(conversationControllerProvider.notifier)
                  .deleteConversation(targetUserId);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text('${l10n.deleteChat} ${l10n.successful}')),
                );
                context.go('/chat');
              }
            },
            child: Text(l10n.deleteChat,
                style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
