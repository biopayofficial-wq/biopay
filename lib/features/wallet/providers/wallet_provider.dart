import 'package:flutter/foundation.dart';
import '../services/wallet_service.dart';
import '../models/wallet_transaction_models.dart';

class WalletProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  double _balance = 0.0;
  double get balance => _balance;

  List<TransactionModel> _transactions = [];
  List<TransactionModel> get transactions => _transactions;

  /// Initial load or explicit refresh
  Future<void> refreshBalance() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final wallet = await WalletService.instance.fetchBalance();
      if (wallet != null) {
        _balance = wallet.balance;
      } else {
        _error = 'Wallet not found';
      }

      _transactions = await WalletService.instance.fetchTransactions();
    } catch (e) {
      _error = 'Network issue. Could not refresh wallet.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // legacy method mapping
  Future<void> loadWalletData() => refreshBalance();
}
