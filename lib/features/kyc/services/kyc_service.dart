import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/kyc_model.dart';

class KycService {
  KycService._();
  static final KycService instance = KycService._();

  final _supabase = Supabase.instance.client;

  /// Fetch user's KYC record
  Future<KycModel?> getKycRecord() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return null;

    try {
      final response = await _supabase
          .from('kyc')
          .select()
          .eq('user_id', user.id)
          .maybeSingle();

      if (response == null) return null;
      return KycModel.fromJson(response);
    } catch (e) {
      print('Error fetching KYC: $e');
      return null;
    }
  }

  /// Upload a file to Supabase Storage bucket
  Future<String?> uploadImage(File file, String folder) async {
    final user = _supabase.auth.currentUser;
    if (user == null) return null;

    try {
      final fileExt = file.path.split('.').last;
      final fileName = '${const Uuid().v4()}.$fileExt';
      final path = '${user.id}/$folder/$fileName';

      await _supabase.storage.from('kyc_documents').upload(
            path,
            file,
            fileOptions: const FileOptions(cacheControl: '3600', upsert: true),
          );

      // Return public URL
      return _supabase.storage.from('kyc_documents').getPublicUrl(path);
    } catch (e) {
      print('Error uploading image: $e');
      return null;
    }
  }

  /// Submit KYC Application
  Future<bool> submitKyc({
    required String fullName,
    required DateTime dob,
    required String aadhaarLast4,
    required File idProofImage,
    required File selfieImage,
  }) async {
    final user = _supabase.auth.currentUser;
    if (user == null) return false;

    try {
      // 1. Upload Images
      final idProofUrl = await uploadImage(idProofImage, 'id_proofs');
      final selfieUrl = await uploadImage(selfieImage, 'selfies');

      if (idProofUrl == null || selfieUrl == null) {
        throw Exception('Failed to upload documents');
      }

      // 2. Prepare Data
      final data = {
        'user_id': user.id,
        'full_name': fullName,
        'dob': dob.toIso8601String().split('T')[0],
        'aadhaar_last4': aadhaarLast4,
        'id_proof_url': idProofUrl,
        'selfie_url': selfieUrl,
        'status': 'pending',
      };

      // 3. Insert into Database
      await _supabase.from('kyc').insert(data);

      // 4. Update user KYC status
      await _supabase
          .from('users')
          .update({'kyc_status': 'pending'})
          .eq('id', user.id);

      return true;
    } catch (e) {
      print('Error submitting KYC: $e');
      return false;
    }
  }
}
