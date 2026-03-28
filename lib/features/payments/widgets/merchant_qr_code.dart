import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

/// A widget that generates a secure Merchant QR code
class MerchantQrCode extends StatelessWidget {
  final String merchantId;
  final String merchantName;
  final double size;

  const MerchantQrCode({
    super.key,
    required this.merchantId,
    required this.merchantName,
    this.size = 200.0,
  });

  @override
  Widget build(BuildContext context) {
    // The payload format typically expected by the BioPay scanner
    final qrPayload = 'biopay:merchant:\$merchantId';

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          QrImageView(
            data: qrPayload,
            version: QrVersions.auto,
            size: size,
            eyeStyle: const QrEyeStyle(
              eyeShape: QrEyeShape.square,
              color: Colors.black,
            ),
            dataModuleStyle: const QrDataModuleStyle(
              dataModuleShape: QrDataModuleShape.square,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            merchantName,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Scan to pay securely',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
