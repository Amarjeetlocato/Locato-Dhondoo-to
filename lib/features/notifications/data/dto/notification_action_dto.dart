import '../../domain/models/notification_action.dart';

/// Data Transfer Object for Notification Actions.
/// In this architecture, it maps directly to the Domain Model for simplicity,
/// but can be extended for data-layer specific logic (e.g. Hive/SQLite storage).
typedef NotificationActionDto = NotificationAction;
