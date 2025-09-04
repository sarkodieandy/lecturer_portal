import 'package:flutter/foundation.dart';
import '../models/certificate.dart';

class CertificateProvider with ChangeNotifier {
  List<Certificate> _certificates = [];
  bool _isLoading = false;

  List<Certificate> get certificates => _certificates;
  bool get isLoading => _isLoading;

  // Initialize with sample data
  void initializeSampleData() {
    _certificates = [
      Certificate(
        id: '1',
        studentId: '1',
        studentName: 'Yaw Asare',
        courseId: '1',
        courseTitle: 'Field Tactics Basics',
        instructorId: 'instructor_1',
        instructorName: 'Instructor Smith',
        completedAt: DateTime.now().subtract(const Duration(days: 1)),
        status: CertificateStatus.pending,
      ),
      Certificate(
        id: '2',
        studentId: '2',
        studentName: 'Akosua Nkrumah',
        courseId: '3',
        courseTitle: 'Logistics 101',
        instructorId: 'instructor_1',
        instructorName: 'Instructor Smith',
        completedAt: DateTime.now().subtract(const Duration(days: 2)),
        status: CertificateStatus.pending,
      ),
    ];
    notifyListeners();
  }

  void addCertificate(Certificate certificate) {
    _certificates.add(certificate);
    notifyListeners();
  }

  void updateCertificate(Certificate updatedCertificate) {
    final index = _certificates.indexWhere(
      (cert) => cert.id == updatedCertificate.id,
    );
    if (index != -1) {
      _certificates[index] = updatedCertificate;
      notifyListeners();
    }
  }

  void approveCertificate(String certificateId, String approvedBy) {
    final certificate = _certificates.firstWhere(
      (cert) => cert.id == certificateId,
    );
    final updatedCertificate = Certificate(
      id: certificate.id,
      studentId: certificate.studentId,
      studentName: certificate.studentName,
      courseId: certificate.courseId,
      courseTitle: certificate.courseTitle,
      instructorId: certificate.instructorId,
      instructorName: certificate.instructorName,
      completedAt: certificate.completedAt,
      status: CertificateStatus.approved,
      approvedAt: DateTime.now(),
      approvedBy: approvedBy,
      certificateUrl: certificate.certificateUrl,
      metadata: certificate.metadata,
    );
    updateCertificate(updatedCertificate);
  }

  void rejectCertificate(String certificateId) {
    final certificate = _certificates.firstWhere(
      (cert) => cert.id == certificateId,
    );
    final updatedCertificate = Certificate(
      id: certificate.id,
      studentId: certificate.studentId,
      studentName: certificate.studentName,
      courseId: certificate.courseId,
      courseTitle: certificate.courseTitle,
      instructorId: certificate.instructorId,
      instructorName: certificate.instructorName,
      completedAt: certificate.completedAt,
      status: CertificateStatus.rejected,
      certificateUrl: certificate.certificateUrl,
      metadata: certificate.metadata,
    );
    updateCertificate(updatedCertificate);
  }

  List<Certificate> getPendingCertificates() {
    return _certificates
        .where((cert) => cert.status == CertificateStatus.pending)
        .toList();
  }

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
