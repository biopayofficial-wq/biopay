class KycModel {
  final String id;
  final String userId;
  final String fullName;
  final DateTime dob;
  final String aadhaarLast4;
  final String? idProofUrl;
  final String? selfieUrl;
  final String status;
  final DateTime createdAt;

  KycModel({
    required this.id,
    required this.userId,
    required this.fullName,
    required this.dob,
    required this.aadhaarLast4,
    this.idProofUrl,
    this.selfieUrl,
    required this.status,
    required this.createdAt,
  });

  factory KycModel.fromJson(Map<String, dynamic> json) {
    return KycModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      fullName: json['full_name'] as String,
      dob: DateTime.parse(json['dob'] as String),
      aadhaarLast4: json['aadhaar_last4'] as String,
      idProofUrl: json['id_proof_url'] as String?,
      selfieUrl: json['selfie_url'] as String?,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'full_name': fullName,
      'dob': dob.toIso8601String().split('T')[0], // YYYY-MM-DD
      'aadhaar_last4': aadhaarLast4,
      'id_proof_url': idProofUrl,
      'selfie_url': selfieUrl,
      'status': status,
    };
  }
}
