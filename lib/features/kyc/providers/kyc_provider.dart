import 'dart:io';
import 'package:flutter/material.dart';
import '../services/kyc_service.dart';
import '../models/kyc_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class KycProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  KycModel? _kycRecord;
  KycModel? get kycRecord => _kycRecord;

  String get kycStatus {
    if (_kycRecord != null) return _kycRecord!.status;
    return 'unverified';
  }

  Future<void> loadKycStatus() async {
    _isLoading = true;
    notifyListeners();

    _kycRecord = await KycService.instance.getKycRecord();

    // If local record is null, check user table as fallback
    if (_kycRecord == null) {
       final user = Supabase.instance.client.auth.currentUser;
       if (user != null) {
          try {
             final res = await Supabase.instance.client.from('users').select('kyc_status').eq('id', user.id).maybeSingle();
             if (res != null) {
                 // We only have the status
                 // To display 'pending' or 'verified' properly
                 if (res['kyc_status'] == 'verified') {
                     // Normally we'd want the full record, but status helps UI
                 }
             }
          } catch (_) {}
       }
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> submitApplication({
    required String fullName,
    required DateTime dob,
    required String aadhaarFull, // We will only store last 4!
    required File idProof,
    required File selfie,
  }) async {
    _isLoading = true;
    notifyListeners();

    // Mask logic
    final String last4 = aadhaarFull.length >= 4 
      ? aadhaarFull.substring(aadhaarFull.length - 4) 
      : aadhaarFull;

    final success = await KycService.instance.submitKyc(
      fullName: fullName,
      dob: dob,
      aadhaarLast4: last4,
      idProofImage: idProof,
      selfieImage: selfie,
    );

    if (success) {
      await loadKycStatus();
    }

    _isLoading = false;
    notifyListeners();
    return success;
  }
}
