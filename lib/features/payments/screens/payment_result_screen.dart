import 'package:flutter/material.dart';

class PaymentResultScreen extends StatelessWidget {
  final bool success;
  final double amount;
  final String receiverName;
  final String? transactionId;
  final String? errorMessage;

  const PaymentResultScreen({
    super.key,
    required this.success,
    required this.amount,
    required this.receiverName,
    this.transactionId,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: success ? Colors.green[50] : Colors.red[50],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Hero Icon Animation
              TweenAnimationBuilder(
                tween: Tween<double>(begin: 0, end: 1),
                duration: const Duration(milliseconds: 600),
                builder: (context, double val, child) {
                  return Transform.scale(
                    scale: val,
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: success ? Colors.green : Colors.red,
                      child: Icon(
                        success ? Icons.check : Icons.close,
                        size: 60,
                        color: Colors.white,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 40),
              
              Text(
                success ? 'Payment Successful!' : 'Payment Failed',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: success ? Colors.green[800] : Colors.red[800],
                ),
              ),
              
              const SizedBox(height: 24),
              
              Text(
                '₹\${amount.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),
              
              const SizedBox(height: 16),
              
              Text(
                success ? 'to \$receiverName' : (errorMessage ?? 'Transaction declined.'),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18, color: Colors.black54),
              ),
              
              if (success && transactionId != null) ...[
                const SizedBox(height: 32),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Txn ID', style: TextStyle(color: Colors.grey)),
                      Text(transactionId!.split('-').first.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
              
              const Spacer(),
              
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // Pop back to root (Home Dashboard)
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: success ? Colors.green : Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Back to Home', style: TextStyle(color: Colors.white, fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
