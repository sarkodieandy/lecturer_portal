class Announcement {
  final String id;
  final String title;
  final String content;
  final String instructorId;
  final String instructorName;
  final AnnouncementType type;
  final AnnouncementPriority priority;
  final List<String> targetAudience; // student IDs or 'all'
  final DateTime createdAt;
  final DateTime? expiresAt;
  final bool isActive;
  final List<String> attachments;

  Announcement({
    required this.id,
    required this.title,
    required this.content,
    required this.instructorId,
    required this.instructorName,
    required this.type,
    required this.priority,
    required this.targetAudience,
    required this.createdAt,
    this.expiresAt,
    required this.isActive,
    this.attachments = const [],
  });

  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      id: json['id'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      instructorId: json['instructor_id'] as String,
      instructorName: json['instructor_name'] as String,
      type: AnnouncementType.values.firstWhere(
        (e) => e.toString() == 'AnnouncementType.${json['type']}',
      ),
      priority: AnnouncementPriority.values.firstWhere(
        (e) => e.toString() == 'AnnouncementPriority.${json['priority']}',
      ),
      targetAudience: List<String>.from(json['target_audience']),
      createdAt: DateTime.parse(json['created_at'] as String),
      expiresAt: json['expires_at'] != null
          ? DateTime.parse(json['expires_at'] as String)
          : null,
      isActive: json['is_active'] as bool,
      attachments: List<String>.from(json['attachments'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'instructor_id': instructorId,
      'instructor_name': instructorName,
      'type': type.toString().split('.').last,
      'priority': priority.toString().split('.').last,
      'target_audience': targetAudience,
      'created_at': createdAt.toIso8601String(),
      'expires_at': expiresAt?.toIso8601String(),
      'is_active': isActive,
      'attachments': attachments,
    };
  }

  Announcement copyWith({
    String? id,
    String? title,
    String? content,
    String? instructorId,
    String? instructorName,
    AnnouncementType? type,
    AnnouncementPriority? priority,
    List<String>? targetAudience,
    DateTime? createdAt,
    DateTime? expiresAt,
    bool? isActive,
    List<String>? attachments,
  }) {
    return Announcement(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      instructorId: instructorId ?? this.instructorId,
      instructorName: instructorName ?? this.instructorName,
      type: type ?? this.type,
      priority: priority ?? this.priority,
      targetAudience: targetAudience ?? this.targetAudience,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      isActive: isActive ?? this.isActive,
      attachments: attachments ?? this.attachments,
    );
  }
}

enum AnnouncementType { general, course, urgent, maintenance }

enum AnnouncementPriority { low, medium, high, critical }

class Message {
  final String id;
  final String senderId;
  final String receiverId;
  final String senderName;
  final String receiverName;
  final String content;
  final MessageType type;
  final DateTime sentAt;
  final bool isRead;
  final List<String> attachments;

  Message({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.senderName,
    required this.receiverName,
    required this.content,
    required this.type,
    required this.sentAt,
    required this.isRead,
    this.attachments = const [],
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'] as String,
      senderId: json['sender_id'] as String,
      receiverId: json['receiver_id'] as String,
      senderName: json['sender_name'] as String,
      receiverName: json['receiver_name'] as String,
      content: json['content'] as String,
      type: MessageType.values.firstWhere(
        (e) => e.toString() == 'MessageType.${json['type']}',
      ),
      sentAt: DateTime.parse(json['sent_at'] as String),
      isRead: json['is_read'] as bool,
      attachments: List<String>.from(json['attachments'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sender_id': senderId,
      'receiver_id': receiverId,
      'sender_name': senderName,
      'receiver_name': receiverName,
      'content': content,
      'type': type.toString().split('.').last,
      'sent_at': sentAt.toIso8601String(),
      'is_read': isRead,
      'attachments': attachments,
    };
  }
}

enum MessageType { text, image, file, system }
