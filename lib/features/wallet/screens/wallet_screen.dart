import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/routing/app_router.dart';
import '../providers/wallet_provider.dart';
import '../../kyc/providers/kyc_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/quick_action_button.dart';
import '../../../shared/widgets/transaction_item.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({Key? key}) : super(key: key);

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WalletProvider>().refreshBalance();
      context.read<KycProvider>().loadKycStatus();
    });
  }

  Widget _buildShimmerBalance() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        height: 60,
        width: 200,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  Widget _buildShimmerTransactions() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Column(
        children: List.generate(
          3,
          (index) => Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(height: 16, width: double.infinity, color: Colors.white),
                      const SizedBox(height: 8),
                      Container(height: 12, width: 100, color: Colors.white),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wallet = context.watch<WalletProvider>();
    final kyc = context.watch<KycProvider>();

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        title: const Text('My Wallet', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner, color: Colors.black),
            onPressed: () => Navigator.pushNamed(context, AppRouter.qrScanner),
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await context.read<WalletProvider>().refreshBalance();
            await context.read<KycProvider>().loadKycStatus();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // ── KYC Warning Banner ────────────────────────────────
                if (kyc.kycStatus == 'unverified' || kyc.kycStatus == 'rejected') ...[
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, AppRouter.kycVerification),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red[200]!),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.warning, color: Colors.red),
                          SizedBox(width: 8),
                          Expanded(child: Text('Complete KYC to unlock payments', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold))),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],

                // ── Big Wallet Balance ────────────────────────────────
                const Text('Available Balance', style: TextStyle(color: Colors.grey, fontSize: 16)),
                const SizedBox(height: 8),

                if (wallet.isLoading && wallet.balance == 0) // Shimmer only on initial empty load
                  _buildShimmerBalance()
                else if (wallet.error != null && wallet.balance == 0)
                  Column(
                    children: [
                      Text('Error loading balance', style: TextStyle(color: Colors.red[300])),
                      TextButton.icon(
                        icon: const Icon(Icons.refresh),
                        label: const Text('Tap to Retry'),
                        onPressed: wallet.refreshBalance,
                      ),
                    ],
                  )
                else
                  Text(
                    '₹\${wallet.balance.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),

                const SizedBox(height: 40),

                // ── Quick Actions ───────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    QuickActionButton(
                      icon: Icons.send_rounded,
                      label: 'Send',
                      onTap: () => Navigator.pushNamed(context, AppRouter.sendMoney),
                    ),
                    QuickActionButton(
                      icon: Icons.account_balance_wallet,
                      label: 'Add',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Add funds not implemented yet')));
                      },
                    ),
                    QuickActionButton(
                      icon: Icons.history,
                      label: 'History',
                      onTap: () => Navigator.pushNamed(context, AppRouter.transactionHistory),
                    ),
                  ],
                ),
                
                const SizedBox(height: 48),

                // ── Recent Transactions ─────────────────────────
                Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     const Text('Recent Transactions', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                     TextButton(
                       onPressed: () => Navigator.pushNamed(context, AppRouter.transactionHistory),
                       child: const Text('See All'),
                     )
                   ],
                ),
                const SizedBox(height: 16),

                if (wallet.isLoading && wallet.transactions.isEmpty)
                  _buildShimmerTransactions()
                else if (wallet.transactions.isEmpty)
                  const centerMsg(msg: 'No recent transactions')
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: wallet.transactions.length > 5 ? 5 : wallet.transactions.length,
                    separatorBuilder: (_, __) => const Divider(height: 24),
                    itemBuilder: (context, index) {
                      final tx = wallet.transactions[index];
                      return TransactionItem(transaction: tx);
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class centerMsg extends StatelessWidget {
  final String msg;
  const centerMsg({super.key, required this.msg});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Text(msg, style: const TextStyle(color: Colors.grey)),
    );
  }
}
