class NotificationAction {
  final String key;
  final String label;
  final String type;

  final String? endpoint;
  final String? method;

  final bool authenticationRequired;

  const NotificationAction({
    required this.key,
    required this.label,
    required this.type,
    this.endpoint,
    this.method,
    this.authenticationRequired = false,
  });

  factory NotificationAction.fromJson(
    Map<String, dynamic> json,
  ) {
    return NotificationAction(
      key: json['key'] ?? '',
      label: json['label'] ?? '',
      type: json['type'] ?? '',
      endpoint: json['endpoint'],
      method: json['method'],
      authenticationRequired:
          json['authenticationRequired'] ?? false,
    );
  }
}
