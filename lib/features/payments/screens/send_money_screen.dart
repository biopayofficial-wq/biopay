import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/payment_provider.dart';
import '../../wallet/providers/wallet_provider.dart';
import '../models/payment_result.dart';
import 'payment_result_screen.dart';

class SendMoneyScreen extends StatefulWidget {
  const SendMoneyScreen({super.key});

  @override
  State<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen> {
  final TextEditingController _amountController = TextEditingController();

  void _showConfirmation(double amount) {
    final paymentProv = context.read<PaymentProvider>();
    final receiverName = paymentProv.receiverDetails?['full_name'] ?? 'Unknown Receiver';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Confirm Payment', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                const SizedBox(height: 24),
                
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    children: [
                      Text('To: $receiverName', style: const TextStyle(fontSize: 16)),
                      const SizedBox(height: 8),
                      Text('₹${amount.toStringAsFixed(2)}', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    Navigator.pop(ctx); // Close sheet
                    _processPayment(amount);
                  },
                  child: const Text('Proceed to Pay securely', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _processPayment(double amount) async {
    final paymentProvider = context.read<PaymentProvider>();
    
    // Execute RPC + Biometrics
    final result = await paymentProvider.executePayment(amount);

    if (!mounted) return;

    if (result is PaymentSuccess || result is PaymentDuplicate) {
      // Idempotent -> Success!
      context.read<WalletProvider>().refreshBalance();

      final transactionId = result is PaymentSuccess ? result.transactionId : 'N/A - Recovered';
      
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => PaymentResultScreen(
            success: true,
            amount: amount,
            receiverName: paymentProvider.receiverDetails?['full_name'] ?? 'Unknown',
            transactionId: transactionId,
          ),
        ),
      );
    } else {
      // It Failed.
      String errorMessage = 'Transaction Failed';
      if (result is PaymentInsufficientFunds) errorMessage = result.message;
      if (result is PaymentFailed) errorMessage = result.error;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => PaymentResultScreen(
            success: false,
            amount: amount,
            receiverName: paymentProvider.receiverDetails?['full_name'] ?? 'Unknown',
            errorMessage: errorMessage,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<PaymentProvider, WalletProvider>(
      builder: (context, paymentProv, walletProv, child) {
        final isProcessing = paymentProv.isLoading;
        final receiverName = paymentProv.receiverDetails?['full_name'] ?? 'Unknown Receiver';

        return Scaffold(
          appBar: AppBar(
            title: const Text('Send Money'),
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            elevation: 0,
          ),
          backgroundColor: Colors.white,
          body: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Color(0xFF6C63FF),
                  child: Icon(Icons.person, size: 40, color: Colors.white),
                ),
                const SizedBox(height: 16),
                Text('Paying $receiverName', 
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)
                ),
                Text('Available Balance: ₹${walletProv.balance.toStringAsFixed(2)}', 
                  style: const TextStyle(color: Colors.grey)
                ),
                const SizedBox(height: 40),
                
                TextField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                  autofocus: true,
                  readOnly: isProcessing,
                  decoration: const InputDecoration(
                    prefixText: '₹ ',
                    border: InputBorder.none,
                    hintText: '0',
                  ),
                ),
                
                const Spacer(),
                
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: isProcessing ? null : () {
                      final amountInput = _amountController.text.trim();
                      final amount = double.tryParse(amountInput);
                      if (amount == null || amount <= 0) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Please enter a valid amount')),
                        );
                        return;
                      }
                      _showConfirmation(amount);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C63FF),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      disabledBackgroundColor: const Color(0xFF6C63FF).withOpacity(0.5),
                    ),
                    child: isProcessing
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('PAY SECURELY', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 16),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.fingerprint, color: Colors.grey, size: 16),
                    SizedBox(width: 4),
                    Text('Biometric authentication required', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
