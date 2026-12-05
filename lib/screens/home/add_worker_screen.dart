import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../../state/app_state.dart';
import '../../widgets/common_widgets.dart';

class AddWorkerScreen extends StatefulWidget {
  const AddWorkerScreen({super.key});

  @override
  State<AddWorkerScreen> createState() => _AddWorkerScreenState();
}

class _AddWorkerScreenState extends State<AddWorkerScreen> {
  final _nameController = TextEditingController();
  final _salaryController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _salaryController.dispose();
    super.dispose();
  }

  void _saveWorker() {
    final appState = AppStateProvider.of(context);
    final name = _nameController.text.trim();
    final cleanSalary = _salaryController.text.replaceAll(',', '').trim();

    if (name.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please enter worker name')));
      return;
    }

    // Monthly Salary မထည့်ထားပါက 0 အဖြစ် သတ်မှတ်မည်
    double salary = 0;
    if (cleanSalary.isNotEmpty) {
      final parsed = double.tryParse(cleanSalary);
      if (parsed == null || parsed < 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter a valid salary amount')),
        );
        return;
      }
      salary = parsed;
    }

    appState.addWorker(name, salary);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final currency = AppStateProvider.of(context).currency;

    return Scaffold(
      appBar: AppBar(title: const Text('Add Worker')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            AppCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: CircleAvatar(
                      radius: 42,
                      backgroundColor: AppColors.softGreenBg,
                      child: Icon(
                        Icons.person,
                        color: AppColors.primaryGreen,
                        size: 46,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Center(
                    child: Text(
                      'New Worker Information',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const FormFieldLabel(text: 'Worker Name', isRequired: true),
                  TextField(
                    controller: _nameController,
                    decoration: appInputDecoration(
                      hintText: 'Enter worker name',
                    ),
                  ),
                  const SizedBox(height: 18),
                  const FormFieldLabel(
                    text: 'Monthly Salary',
                    optionalText: '(Optional)',
                  ),
                  TextField(
                    controller: _salaryController,
                    keyboardType: TextInputType.number,
                    decoration: appInputDecoration(
                      hintText: 'Enter salary amount ($currency)',
                      suffixIcon: Container(
                        width: 70,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          border: Border(
                            left: BorderSide(color: AppColors.borderLight),
                          ),
                        ),
                        child: Text(
                          currency,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            PrimaryButton(label: 'Add Worker', onPressed: _saveWorker),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Cancel',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
