import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routing/app_router.dart';
import '../providers/wallet_provider.dart';
import '../../kyc/providers/kyc_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/quick_action_button.dart';
import '../../../shared/widgets/transaction_item.dart';
import '../../../shared/widgets/wallet_balance_card.dart';

class HomeDashboard extends StatefulWidget {
  const HomeDashboard({Key? key}) : super(key: key);

  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WalletProvider>().loadWalletData();
      context.read<KycProvider>().loadKycStatus();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Watch the wallet and kyc state
    final wallet = context.watch<WalletProvider>();
    final kyc = context.watch<KycProvider>();

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await context.read<WalletProvider>().loadWalletData();
            await context.read<KycProvider>().loadKycStatus();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Header ──────────────────────────────────────
                _buildHeader(context),
                const SizedBox(height: 16),
                
                if (kyc.kycStatus == 'unverified' || kyc.kycStatus == 'rejected')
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
                           Icon(Icons.arrow_forward_ios, size: 16, color: Colors.red),
                         ],
                       ),
                     ),
                   )
                else if (kyc.kycStatus == 'pending')
                   Container(
                     padding: const EdgeInsets.all(12),
                     decoration: BoxDecoration(
                       color: Colors.orange[50],
                       borderRadius: BorderRadius.circular(8),
                       border: Border.all(color: Colors.orange[200]!),
                     ),
                     child: const Row(
                       children: [
                         Icon(Icons.pending, color: Colors.orange),
                         SizedBox(width: 8),
                         Expanded(child: Text('KYC Verification Pending', style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold))),
                       ],
                     ),
                   ),

                const SizedBox(height: 16),

                // ── Wallet Balance ──────────────────────────────
                WalletBalanceCard(
                  balance: wallet.balance,
                  onAddMoneyTap: () {
                    // Just a mock action for now
                  },
                ),
                const SizedBox(height: 32),

                // ── Quick Actions ───────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    QuickActionButton(
                      icon: Icons.qr_code_scanner,
                      label: 'Scan QR',
                      onTap: () {
                        Navigator.pushNamed(context, AppRouter.qrScanner);
                      },
                    ),
                    QuickActionButton(
                      icon: Icons.send_rounded,
                      label: 'Send',
                      onTap: () {
                        Navigator.pushNamed(context, AppRouter.sendMoney);
                      },
                    ),
                    QuickActionButton(
                      icon: Icons.account_balance_outlined,
                      label: 'Pay Bank',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Pay Bank not implemented')),
                        );
                      },
                    ),
                    QuickActionButton(
                      icon: Icons.more_horiz,
                      label: 'More',
                      onTap: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 32),

                // ── Recent Transactions ─────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Recent Transactions',
                      style: AppTypography.heading3.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(
                            context, AppRouter.transactionHistory);
                      },
                      child: Text(
                        'See All',
                        style: AppTypography.buttonText.copyWith(
                          color: AppColors.accent,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Display up to 3 recent transactions
                if (wallet.transactions.isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Text(
                        'No recent transactions.',
                        style: AppTypography.bodyText.copyWith(
                          color: AppColors.textHint,
                        ),
                      ),
                    ),
                  )
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: wallet.transactions.length > 3
                        ? 3
                        : wallet.transactions.length,
                    separatorBuilder: (_, __) =>
                        const Divider(color: AppColors.divider),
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

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const CircleAvatar(
              radius: 24,
              backgroundColor: AppColors.primaryMid,
              child: Icon(Icons.person, color: AppColors.textOnDark),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good Morning,',
                  style: AppTypography.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                Text(
                  'John Doe',
                  style: AppTypography.heading3.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ],
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.backgroundCard,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.border),
          ),
          child: IconButton(
            icon: const Icon(Icons.notifications_none,
                color: AppColors.textPrimary),
            onPressed: () {
              Navigator.pushNamed(context, AppRouter.notifications);
            },
          ),
        ),
      ],
    );
  }
}
