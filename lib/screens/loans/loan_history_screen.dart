import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../state/app_state.dart';
import 'loan_details_screen.dart';

class LoanHistoryScreen extends StatelessWidget {
  final String workerId;

  const LoanHistoryScreen({super.key, required this.workerId});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateProvider.of(context);
    final loans = appState.getLoansForWorker(workerId);
    final currency = appState.currency;

    return Scaffold(
      appBar: AppBar(title: const Text('Loan History')),
      body: loans.isEmpty
          ? _buildEmptyState()
          : ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: loans.length,
              separatorBuilder: (_, _) =>
                  const Divider(height: 1, color: AppColors.borderLight),
              itemBuilder: (context, index) {
                final loan = loans[index];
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
                      vertical: 16,
                      horizontal: 4,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            AppFormatters.formatDate(loan.date),
                            style: const TextStyle(
                              fontSize: 16,
                              color: AppColors.textPrimary,
                            ),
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
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Custom Illustration matching image_feb8d4.jpg
            SizedBox(
              width: 170,
              height: 165,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Soft Green Circle Backdrop
                  Container(
                    width: 136,
                    height: 136,
                    decoration: const BoxDecoration(
                      color: AppColors.softGreenBg,
                      shape: BoxShape.circle,
                    ),
                  ),
                  // Top-left sparkle lines
                  Positioned(
                    top: 12,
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
                    top: 4,
                    left: 42,
                    child: Transform.rotate(
                      angle: -0.2,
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
                    top: 26,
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
                  // Document Card
                  Container(
                    width: 92,
                    height: 116,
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 3.5,
                              width: 40,
                              decoration: BoxDecoration(
                                color: const Color(0xFFB5D2C0),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              height: 3.5,
                              width: 28,
                              decoration: BoxDecoration(
                                color: const Color(0xFFB5D2C0),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ],
                        ),
                        Center(
                          child: Container(
                            width: 34,
                            height: 34,
                            decoration: const BoxDecoration(
                              color: Color(0xFF8BB89D),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.close_rounded,
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 3.5,
                              width: 32,
                              decoration: BoxDecoration(
                                color: const Color(0xFFB5D2C0),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              height: 3.5,
                              width: 22,
                              decoration: BoxDecoration(
                                color: const Color(0xFFB5D2C0),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Stacked Coins at Bottom-Right
                  Positioned(
                    right: 12,
                    bottom: 14,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _buildCoinStack(height: 12),
                        const SizedBox(width: 4),
                        _buildCoinStack(height: 28),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'No Loan Records Yet',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'There are no loan records for this worker yet.\nAny new loan records will appear here.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: AppColors.textSecondary,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildCoinStack({required double height}) {
    return Container(
      width: 26,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFF8BB89D),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.primaryGreen, width: 2),
      ),
    );
  }
}
