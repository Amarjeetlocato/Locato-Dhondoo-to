enum ReportTargetType { PRODUCT, SERVICE, SHOP, REEL, COMMENT, USER }

enum ReportReason { 
  SPAM, 
  FAKE_INFORMATION, 
  HARASSMENT, 
  ABUSE, 
  COPYRIGHT, 
  ADULT_CONTENT, 
  VIOLENCE, 
  OTHER 
}

class Report {
  final String? id;
  final String userId;
  final ReportTargetType targetType;
  final String targetId;
  final ReportReason reason;
  final String description;

  Report({
    this.id,
    required this.userId,
    required this.targetType,
    required this.targetId,
    required this.reason,
    required this.description,
  });

  Map<String, dynamic> toJson() {
    return {
      'targetType': targetType.name,
      'targetId': targetId,
      'reason': reason.name,
      'description': description,
    };
  }
}
