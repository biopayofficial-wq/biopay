import 'package:flutter/foundation.dart';
import '../models/payment_result.dart';
import '../services/payment_service.dart';
import '../../../core/utils/biometric_auth_service.dart';

class PaymentProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  PaymentResult? _lastResult;
  PaymentResult? get lastResult => _lastResult;

  Map<String, dynamic>? _receiverDetails;
  Map<String, dynamic>? get receiverDetails => _receiverDetails;

  /// Scans & Assigns receiver
  Future<bool> prefetchReceiver(String receiverId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    _receiverDetails = await PaymentService.instance.getReceiverDetails(receiverId);

    _isLoading = false;
    notifyListeners();

    return _receiverDetails != null;
  }

  /// E2E Payment Flow Orchestrator
  Future<PaymentResult> executePayment(double amount) async {
    if (_receiverDetails == null) {
      _errorMessage = 'No receiver selected.';
      notifyListeners();
      return PaymentFailed(_errorMessage!);
    }

    _isLoading = true;
    _errorMessage = null;
    _lastResult = null;
    notifyListeners();

    // 1. Mandatory Biometric Security Gate
    final isAuthenticated = await BiometricAuthService.instance.authenticate(
      reason: 'Use Biometrics to confirm ₹\${amount.toStringAsFixed(2)} payment',
    );

    if (!isAuthenticated) {
      _isLoading = false;
      _errorMessage = 'Biometric verification failed or cancelled.';
      _lastResult = PaymentFailed(_errorMessage!);
      notifyListeners();
      return _lastResult!;
    }

    // 2. RPC Execution Layer
    _lastResult = await PaymentService.instance.executeTransfer(
      receiverId: _receiverDetails!['user_id'],
      amount: amount,
    );

    if (_lastResult is PaymentFailed) {
      _errorMessage = (_lastResult as PaymentFailed).error;
    } else if (_lastResult is PaymentInsufficientFunds) {
      _errorMessage = (_lastResult as PaymentInsufficientFunds).message;
    }

    _isLoading = false;
    notifyListeners();
    return _lastResult!;
  }

  void reset() {
    _receiverDetails = null;
    _isLoading = false;
    _errorMessage = null;
    _lastResult = null;
    notifyListeners();
  }
}
