import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/wallet_transaction_models.dart';

class WalletService {
  WalletService._();
  static final WalletService instance = WalletService._();

  final _supabase = Supabase.instance.client;

  /// Fetches the current user's wallet balance
  Future<WalletModel?> fetchBalance() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return null;

    try {
      final res = await _supabase
          .from('wallet')
          .select()
          .eq('user_id', user.id)
          .maybeSingle();

      if (res != null) {
        return WalletModel.fromJson(res);
      }
      return null;
    } catch (e) {
      print('Error fetching wallet balance: $e');
      throw Exception('Failed to load wallet data');
    }
  }

  /// Fetch Transaction History
  Future<List<TransactionModel>> fetchTransactions() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return [];

    try {
      final res = await _supabase
          .from('transactions')
          .select('''
            *,
            receiver_users:kyc!transactions_receiver_id_fkey(full_name),
            sender_users:kyc!transactions_sender_id_fkey(full_name)
          ''')
          .or('sender_id.eq.\${user.id},receiver_id.eq.\${user.id}')
          .order('created_at', ascending: false)
          .limit(20);

      return (res as List).map((t) => TransactionModel.fromJson(t)).toList();
    } catch (e) {
      print('Error fetching transactions: $e');
      throw Exception('Failed to load transaction history');
    }
  }
}
