import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../../state/app_state.dart';
import '../../widgets/common_widgets.dart';
import 'add_worker_screen.dart';
import 'worker_details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateProvider.of(context);
    final workers = appState.workers;

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: workers.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
              itemCount: workers.length,
              itemBuilder: (context, index) {
                final worker = workers[index];
                return AppCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            WorkerDetailsScreen(workerId: worker.id),
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 26,
                        backgroundColor: AppColors.softGreenBg,
                        child: Icon(
                          Icons.person,
                          color: AppColors.avatarIcon,
                          size: 30,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          worker.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right,
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'home_add_worker_fab',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddWorkerScreen()),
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
            // Custom Illustration matching image_4529fc.jpg
            SizedBox(
              width: 190,
              height: 185,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Soft Green Backdrop Circle
                  Container(
                    width: 148,
                    height: 148,
                    decoration: const BoxDecoration(
                      color: AppColors.softGreenBg,
                      shape: BoxShape.circle,
                    ),
                  ),
                  // Top-left Sparkle Lines
                  Positioned(
                    top: 16,
                    left: 26,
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
                    top: 8,
                    left: 44,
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
                    top: 30,
                    left: 16,
                    child: Container(
                      width: 14,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.primaryGreen,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  // Clipboard Board
                  Positioned(
                    top: 26,
                    child: Container(
                      width: 102,
                      height: 132,
                      padding: const EdgeInsets.fromLTRB(14, 24, 14, 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xFF3E9762),
                          width: 2.5,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildWorkerRowItem(),
                          _buildWorkerRowItem(),
                          _buildWorkerRowItem(),
                        ],
                      ),
                    ),
                  ),
                  // Top Clipboard Clip
                  Positioned(
                    top: 14,
                    child: Column(
                      children: [
                        Container(
                          width: 22,
                          height: 12,
                          decoration: const BoxDecoration(
                            color: Color(0xFF3E9762),
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(11),
                            ),
                          ),
                          child: Center(
                            child: Container(
                              width: 7,
                              height: 7,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: 46,
                          height: 12,
                          decoration: BoxDecoration(
                            color: const Color(0xFF3E9762),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Bottom-right Person Add Badge
                  Positioned(
                    right: 22,
                    bottom: 14,
                    child: Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF3E9762),
                          width: 2.5,
                        ),
                      ),
                      child: const Icon(
                        Icons.person_add_alt_1_rounded,
                        color: Color(0xFF3E9762),
                        size: 28,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'No Workers Yet',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "You haven't added any workers yet.\nTap the + button to add your first worker.",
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

  Widget _buildWorkerRowItem() {
    return Row(
      children: [
        const Icon(Icons.person, size: 20, color: AppColors.avatarIcon),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 3.5,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFB5D2C0),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 4),
              Container(
                height: 3.5,
                width: 30,
                decoration: BoxDecoration(
                  color: const Color(0xFFB5D2C0),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
