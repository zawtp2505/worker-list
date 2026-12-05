import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../state/app_state.dart';
import 'add_loan_screen.dart';
import 'loan_details_screen.dart';

class LoansScreen extends StatelessWidget {
  const LoansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateProvider.of(context);
    final loans = appState.allLoans;
    final currency = appState.currency;

    return Scaffold(
      appBar: AppBar(title: const Text('Loans')),
      body: loans.isEmpty
          ? _buildEmptyState()
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
              itemCount: loans.length,
              separatorBuilder: (_, _) =>
                  const Divider(height: 1, color: AppColors.borderLight),
              itemBuilder: (context, index) {
                final loan = loans[index];
                final worker = appState.getWorkerById(loan.workerId);
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LoanDetailsScreen(loanId: loan.id),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 4,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                worker?.name ?? 'Unknown Worker',
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                AppFormatters.formatDate(loan.date),
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          AppFormatters.formatCurrency(loan.amount, currency),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.chevron_right,
                          color: AppColors.textSecondary,
                          size: 22,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'loans_add_loan_fab',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddLoanScreen()),
          );
        },
        child: const Icon(Icons.add, size: 30),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Custom Illustration matching 011-no-loans.png
            SizedBox(
              width: 190,
              height: 175,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Soft Green Backdrop Circle
                  Container(
                    width: 146,
                    height: 146,
                    decoration: const BoxDecoration(
                      color: AppColors.softGreenBg,
                      shape: BoxShape.circle,
                    ),
                  ),
                  // Top-left Sparkle Lines
                  Positioned(
                    top: 14,
                    left: 24,
                    child: Transform.rotate(
                      angle: -0.6,
                      child: Container(
                        width: 4,
                        height: 14,
                        decoration: BoxDecoration(
                          color: AppColors.primaryGreen,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 6,
                    left: 42,
                    child: Transform.rotate(
                      angle: -0.15,
                      child: Container(
                        width: 4,
                        height: 14,
                        decoration: BoxDecoration(
                          color: AppColors.primaryGreen,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 28,
                    left: 14,
                    child: Container(
                      width: 14,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.primaryGreen,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  // Document Behind Wallet
                  Positioned(
                    top: 18,
                    left: 42,
                    child: Container(
                      width: 88,
                      height: 105,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xFF478F64),
                          width: 2.5,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 4,
                            width: 46,
                            decoration: BoxDecoration(
                              color: const Color(0xFFB5D2C0),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            height: 4,
                            width: 34,
                            decoration: BoxDecoration(
                              color: const Color(0xFFB5D2C0),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            height: 4,
                            width: 24,
                            decoration: BoxDecoration(
                              color: const Color(0xFFB5D2C0),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Green Wallet
                  Positioned(
                    bottom: 22,
                    right: 22,
                    child: Container(
                      width: 104,
                      height: 76,
                      decoration: BoxDecoration(
                        color: const Color(0xFF48A86E),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.primaryGreen,
                          width: 2.5,
                        ),
                      ),
                      child: Stack(
                        children: [
                          // Inner dashed border look
                          Positioned.fill(
                            child: Container(
                              margin: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(11),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.55),
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                          // Wallet Clasp
                          Align(
                            alignment: Alignment.centerRight,
                            child: Container(
                              width: 30,
                              height: 24,
                              decoration: BoxDecoration(
                                color: const Color(0xFF39925C),
                                borderRadius: const BorderRadius.horizontal(
                                  left: Radius.circular(12),
                                ),
                                border: Border.all(
                                  color: AppColors.primaryGreen,
                                  width: 2,
                                ),
                              ),
                              child: Center(
                                child: Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Stacked Coins at Bottom-Left
                  Positioned(
                    left: 22,
                    bottom: 16,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _buildCoinStack(height: 32),
                        const SizedBox(width: 4),
                        _buildCoinStack(height: 16),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'No Loans Yet',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'No loan records have been added yet.\nTap the + button to add your first loan.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: AppColors.textSecondary,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildCoinStack({required double height}) {
    return Container(
      width: 30,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFF7CC198),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.primaryGreen, width: 2.2),
      ),
    );
  }
}
