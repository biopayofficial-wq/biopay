import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/transaction_model.dart';

/// Manages the state of the user's wallet balance and transactions.
/// Phase-4: Connected to Supabase Real-time updates.
class WalletProvider extends ChangeNotifier {
  final _supabase = Supabase.instance.client;
  
  // We'll hardcode a dummy user UUID for Phase-4 demonstration, 
  // until full Auth integration is complete in the app.
  final String _currentUserId = '00000000-0000-0000-0000-000000000001'; 
  
  double _balance = 0.00;
  List<TransactionModel> _transactions = [];

  double get balance => _balance;
  List<TransactionModel> get transactions => _transactions;

  WalletProvider() {
    _initializeRealtimeStreams();
  }

  void _initializeRealtimeStreams() {
    // 1. Listen to Wallet Balance Changes
    _supabase
        .from('wallets')
        .stream(primaryKey: ['id'])
        .eq('user_id', _currentUserId)
        .listen((List<Map<String, dynamic>> data) {
      if (data.isNotEmpty) {
        _balance = (data.first['balance'] as num).toDouble();
        notifyListeners();
      }
    });

    // 2. Listen to Transaction History Changes
    _supabase
        .from('transactions')
        .stream(primaryKey: ['id'])
        // Supabase stream filters only support simple equality today without advanced querying
        // In a real app we'd fetch via API and listen to updates via channel
        .listen((List<Map<String, dynamic>> data) {
      
      final myTransactions = data.where((tx) => 
        tx['sender_id'] == _currentUserId || tx['receiver_id'] == _currentUserId
      ).toList();

      myTransactions.sort((a, b) => 
        DateTime.parse(b['timestamp']).compareTo(DateTime.parse(a['timestamp']))
      );

      _transactions = myTransactions.map((tx) {
        final isDebit = tx['sender_id'] == _currentUserId;
        return TransactionModel(
          id: tx['id'],
          title: tx['transaction_type'] == 'WALLET_TOPUP' ? 'Wallet Deposit' : 
                 (tx['transaction_type'] == 'P2P_TRANSFER' ? 'P2P Transfer' : 'Merchant Payment'),
          amount: (tx['amount'] as num).toDouble(),
          date: DateTime.parse(tx['timestamp']),
          type: isDebit ? TransactionType.debit : TransactionType.credit,
          merchantId: tx['merchant_id'],
        );
      }).toList();

      notifyListeners();
    });
  }

  /// Adds funds to the wallet using Supabase RPC or direct backend call
  Future<void> addFunds(double amount) async {
    // We can call our conceptual edge function '/payment-gateway'
    // For now we'll simulate the RPC to Supabase
    try {
      await _supabase.functions.invoke(
        'payment-gateway',
        body: {'amount': amount, 'userId': _currentUserId, 'paymentMethodId': 'mock_card'},
      );
      // Real-time stream will automatically update balance!
    } catch (e) {
      throw Exception('Payment gateway failed: \$e');
    }
  }

  /// Deducts funds from the wallet and adds a debit transaction via RPC
  Future<void> makePayment({
    required double amount,
    required String title,
    String? merchantId,
  }) async {
    try {
      if (merchantId != null) {
        await _supabase.rpc('process_merchant_payment', params: {
          'p_user_id': _currentUserId,
          'p_merchant_qr_code': merchantId, 
          'p_amount': amount
        });
      } else {
        // Mocking P2P logic
        await _supabase.rpc('process_p2p_transfer', params: {
          'p_sender_id': _currentUserId,
          'p_receiver_phone': '9999999999', // Mock
          'p_amount': amount
        });
      }
      // Real-time stream will catch the update!
    } catch (e) {
      throw Exception('Payment failed: \$e');
    }
  }
}
