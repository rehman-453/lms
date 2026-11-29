class CertificateModel {
  final int id;
  final String certificateNumber;
  final double grade;
  final String issuedAt;
  final String studentName;
  final String studentId;
  final String courseTitle;
  final String instructorName;
  final String downloadUrl;

  CertificateModel({
    required this.id,
    required this.certificateNumber,
    required this.grade,
    required this.issuedAt,
    required this.studentName,
    required this.studentId,
    required this.courseTitle,
    required this.instructorName,
    required this.downloadUrl,
  });

  factory CertificateModel.fromJson(Map<String, dynamic> json) {
    return CertificateModel(
      id: int.tryParse(json['id']?.toString() ?? '') ?? 0,
      certificateNumber: json['certificate_number']?.toString() ?? '',
      grade: double.tryParse(json['grade']?.toString() ?? '') ?? 0,
      issuedAt: json['issued_at']?.toString() ?? '',
      studentName: json['student']?['name']?.toString() ?? 'Student',
      studentId: json['student']?['student_id']?.toString() ?? '',
      courseTitle: json['course']?['title']?.toString() ?? '',
      instructorName: json['instructor']?['name']?.toString() ?? 'Instructor',
      downloadUrl: json['download_url']?.toString() ?? '',
    );
  }
}
