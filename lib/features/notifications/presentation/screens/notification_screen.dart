import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/notifications/domain/entities/notification_type.dart';
import 'package:locato/features/notifications/data/models/notification_model.dart';
import 'package:locato/features/notifications/presentation/providers/notifications_provider.dart';
import 'package:locato/features/notifications/presentation/widgets/notification_factory.dart';
import 'package:locato/features/notifications/presentation/widgets/notification_router.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class NotificationScreen extends ConsumerStatefulWidget {
  final NotificationType? initialType;
  const NotificationScreen({super.key, this.initialType});

  @override
  ConsumerState<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends ConsumerState<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final types = widget.initialType != null ? [widget.initialType!] : NotificationType.values.toList();
    
    return DefaultTabController(
      length: types.length + (widget.initialType == null ? 1 : 0),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.initialType != null ? '${_getLocalizedTypeName(context, widget.initialType!)} ${l10n.notifications}' : l10n.notifications,
            style: const TextStyle(fontWeight: FontWeight.bold)
          ),
          actions: [
            TextButton(
              onPressed: () => ref.read(notificationListProvider(widget.initialType).notifier).markAllAsRead(),
              child: Text(l10n.markAllAsRead),
            ),
            if (widget.initialType == null)
              IconButton(
                icon: const Icon(Icons.settings_outlined),
                onPressed: () => context.push(AppRoutes.notificationSettings),
              ),
          ],
          bottom: types.length > 1 || (widget.initialType == null && types.isNotEmpty)
              ? TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  tabs: [
                    if (widget.initialType == null) Tab(text: l10n.all),
                    ...types.map((NotificationType type) => Tab(text: _getLocalizedTypeName(context, type))),
                  ],
                )
              : null,
        ),
        body: TabBarView(
          children: [
            if (widget.initialType == null) const NotificationListView(type: null),
            ...types.map((NotificationType type) => NotificationListView(type: type)),
          ],
        ),
      ),
    );
  }

  String _getLocalizedTypeName(BuildContext context, NotificationType type) {
    final l10n = context.l10n;
    switch (type) {
      case NotificationType.ORDER:
      case NotificationType.ORDER_CREATED:
      case NotificationType.ORDER_ACCEPTED:
      case NotificationType.ORDER_COMPLETED:
      case NotificationType.ORDER_CANCELLED:
        return l10n.notificationOrder;
      case NotificationType.CHAT:
      case NotificationType.CHAT_MESSAGE:
      case NotificationType.CHAT_SHARED_SHOP:
      case NotificationType.CHAT_SHARED_PRODUCT:
      case NotificationType.CHAT_SHARED_SERVICE:
      case NotificationType.CHAT_SHARED_REEL:
        return l10n.notificationChat;
      case NotificationType.SHOP:
      case NotificationType.SHOP_CREATED:
      case NotificationType.SHOP_OPENED:
      case NotificationType.SHOP_CLOSED:
        return l10n.notificationShop;
      case NotificationType.PRODUCT:
      case NotificationType.NEW_PRODUCT:
      case NotificationType.PRODUCT_HIDDEN:
      case NotificationType.PRODUCT_OUT_OF_STOCK:
      case NotificationType.PRODUCT_BACK_IN_STOCK:
        return l10n.notificationProduct;
      case NotificationType.REEL:
      case NotificationType.NEW_REEL:
      case NotificationType.REEL_FEATURED:
      case NotificationType.REEL_UPDATED:
        return l10n.notificationReel;
      case NotificationType.SERVICE:
      case NotificationType.NEW_SERVICE:
      case NotificationType.SERVICE_UNAVAILABLE:
      case NotificationType.SERVICE_AVAILABLE:
        return l10n.notificationService;
      case NotificationType.FOLLOW:
        return l10n.followers;
      case NotificationType.ADMIN:
        return l10n.notificationAdmin;
      case NotificationType.SYSTEM:
        return l10n.notificationSystem;
      case NotificationType.PROMOTION:
        return l10n.notificationPromotion;
      case NotificationType.BUSINESS_VERIFICATION:
        return l10n.notificationAdmin;
    }
  }
}

class NotificationListView extends ConsumerStatefulWidget {
  final NotificationType? type;
  const NotificationListView({super.key, this.type});

  @override
  ConsumerState<NotificationListView> createState() => _NotificationListViewState();
}

class _NotificationListViewState extends ConsumerState<NotificationListView> {
  final ScrollController _scrollController = ScrollController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      _loadMore();
    }
  }

  Future<void> _loadMore() async {
    _currentPage++;
    await ref.read(notificationListProvider(widget.type).notifier).fetchNextPage(page: _currentPage);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final AsyncValue<List<NotificationModel>> notificationsAsync = ref.watch(notificationListProvider(widget.type));

    return RefreshIndicator(
      onRefresh: () async {
        _currentPage = 0;
        ref.invalidate(notificationListProvider(widget.type));
      },
      child: notificationsAsync.when(
        data: (List<NotificationModel> notifications) {
          if (notifications.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.notifications_none, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text(l10n.noNotifications, style: const TextStyle(color: Colors.grey)),
                ],
              ),
            );
          }

          final grouped = _groupNotifications(notifications, context);
          final entries = grouped.entries.toList();

          return ListView.builder(
            controller: _scrollController,
            itemCount: entries.length + 1,
            itemBuilder: (context, index) {
              if (index == entries.length) {
                return const SizedBox(height: 100);
              }
              
              final entry = entries[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Text(
                      entry.key,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  ...entry.value.map((NotificationModel n) => Dismissible(
                        key: Key(n.notificationId),
                        direction: DismissDirection.endToStart,
                        onDismissed: (_) => ref.read(notificationListProvider(widget.type).notifier).deleteNotification(n.notificationId),
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        child: NotificationCardFactory(
                          notification: n,
                          onTap: () {
                            ref.read(notificationListProvider(widget.type).notifier).markAsRead(n.notificationId);
                            NotificationRouter.navigate(context, n.type, n.targetId, ref);
                          },
                        ),
                      )),
                ],
              );
            },
          );
        },
        loading: () => ListView.builder(
          itemCount: 10,
          itemBuilder: (context, index) => NotificationCardFactory.shimmer(context),
        ),
        error: (Object err, StackTrace stack) => Center(child: Text('${l10n.somethingWentWrong}: $err')),
      ),
    );
  }

  Map<String, List<NotificationModel>> _groupNotifications(List<NotificationModel> notifications, BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final Map<String, List<NotificationModel>> groups = {};
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final thisWeek = today.subtract(const Duration(days: 7));

    for (var n in notifications) {
      final date = DateTime(n.createdAt.year, n.createdAt.month, n.createdAt.day);
      String label;
      if (date == today) {
        label = l10n.today;
      } else if (date == yesterday) {
        label = l10n.yesterday;
      } else if (date.isAfter(thisWeek)) {
        label = l10n.thisWeek;
      } else {
        label = l10n.older;
      }

      if (!groups.containsKey(label)) {
        groups[label] = [];
      }
      groups[label]!.add(n);
    }
    return groups;
  }
}
