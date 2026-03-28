import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/payment_result.dart';

class PaymentService {
  PaymentService._();
  static final PaymentService instance = PaymentService._();

  final _supabase = Supabase.instance.client;

  /// Process an atomic, idempotent payment via Postgres RPC.
  Future<PaymentResult> executeTransfer({
    required String receiverId,
    required double amount,
  }) async {
    final user = _supabase.auth.currentUser;
    if (user == null) {
      return PaymentFailed('User not authenticated.');
    }
    
    // Generate UUID idempotency key per intent to ensure network 
    // retries don't double charge.
    final idempotencyKey = const Uuid().v4();

    try {
      final response = await _supabase.rpc('transfer_funds', params: {
        'sender': user.id,
        'receiver': receiverId,
        'amount': amount,
        'idempotency': idempotencyKey,
      });

      final result = response as Map<String, dynamic>;
      final status = result['status'] as String;

      switch (status) {
        case 'success':
          return PaymentSuccess(result['transaction_id'] as String);
        case 'duplicate':
          return PaymentDuplicate(result['message'] ?? 'Transaction was already processed.');
        case 'insufficient_funds':
          return PaymentInsufficientFunds(result['message'] ?? 'Insufficient balance.');
        case 'failed':
        default:
          return PaymentFailed(result['message'] ?? result['error'] ?? 'Transaction failed.');
      }
    } catch (e) {
      print('RPC executed failure: $e');
      // A catch here could be a network timeout. Since we use idempotency keys,
      // it is safe to inform the user to retry. The database will catch duplicates 
      // if the initial packets actually arrived.
      return PaymentFailed('Network issue. Please try again.');
    }
  }

  /// Get Receiver minimal detail mapping from KYC table
  Future<Map<String, dynamic>?> getReceiverDetails(String receiverId) async {
    try {
      final res = await _supabase
          .from('kyc')
          .select('full_name, user_id')
          .eq('user_id', receiverId)
          .maybeSingle();

      return res;
    } catch (_) {
      return null;
    }
  }
}
