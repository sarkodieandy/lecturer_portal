class Certificate {
  final String id;
  final String studentId;
  final String studentName;
  final String courseId;
  final String courseTitle;
  final String instructorId;
  final String instructorName;
  final DateTime completedAt;
  final CertificateStatus status;
  final DateTime? approvedAt;
  final String? approvedBy;
  final String? certificateUrl;
  final Map<String, dynamic>? metadata;

  Certificate({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.courseId,
    required this.courseTitle,
    required this.instructorId,
    required this.instructorName,
    required this.completedAt,
    required this.status,
    this.approvedAt,
    this.approvedBy,
    this.certificateUrl,
    this.metadata,
  });

  factory Certificate.fromJson(Map<String, dynamic> json) {
    return Certificate(
      id: json['id'] as String,
      studentId: json['student_id'] as String,
      studentName: json['student_name'] as String,
      courseId: json['course_id'] as String,
      courseTitle: json['course_title'] as String,
      instructorId: json['instructor_id'] as String,
      instructorName: json['instructor_name'] as String,
      completedAt: DateTime.parse(json['completed_at'] as String),
      status: CertificateStatus.values.firstWhere(
        (e) => e.toString() == 'CertificateStatus.${json['status']}',
      ),
      approvedAt: json['approved_at'] != null
          ? DateTime.parse(json['approved_at'] as String)
          : null,
      approvedBy: json['approved_by'] as String?,
      certificateUrl: json['certificate_url'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': studentId,
      'student_name': studentName,
      'course_id': courseId,
      'course_title': courseTitle,
      'instructor_id': instructorId,
      'instructor_name': instructorName,
      'completed_at': completedAt.toIso8601String(),
      'status': status.toString().split('.').last,
      'approved_at': approvedAt?.toIso8601String(),
      'approved_by': approvedBy,
      'certificate_url': certificateUrl,
      'metadata': metadata,
    };
  }

  Certificate copyWith({
    String? id,
    String? studentId,
    String? studentName,
    String? courseId,
    String? courseTitle,
    String? instructorId,
    String? instructorName,
    DateTime? completedAt,
    CertificateStatus? status,
    DateTime? approvedAt,
    String? approvedBy,
    String? certificateUrl,
    Map<String, dynamic>? metadata,
  }) {
    return Certificate(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      studentName: studentName ?? this.studentName,
      courseId: courseId ?? this.courseId,
      courseTitle: courseTitle ?? this.courseTitle,
      instructorId: instructorId ?? this.instructorId,
      instructorName: instructorName ?? this.instructorName,
      completedAt: completedAt ?? this.completedAt,
      status: status ?? this.status,
      approvedAt: approvedAt ?? this.approvedAt,
      approvedBy: approvedBy ?? this.approvedBy,
      certificateUrl: certificateUrl ?? this.certificateUrl,
      metadata: metadata ?? this.metadata,
    );
  }
}

enum CertificateStatus { pending, approved, rejected, revoked }
