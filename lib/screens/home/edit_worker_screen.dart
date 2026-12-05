import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../models/worker_model.dart';
import '../../state/app_state.dart';
import '../../widgets/common_widgets.dart';

class EditWorkerScreen extends StatefulWidget {
  final Worker worker;

  const EditWorkerScreen({super.key, required this.worker});

  @override
  State<EditWorkerScreen> createState() => _EditWorkerScreenState();
}

class _EditWorkerScreenState extends State<EditWorkerScreen> {
  late TextEditingController _nameController;
  late TextEditingController _salaryController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.worker.name);
    _salaryController = TextEditingController(
      text: widget.worker.monthlySalary > 0
          ? AppFormatters.formatNumber(widget.worker.monthlySalary)
          : '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _salaryController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    final name = _nameController.text.trim();
    final cleanSalary = _salaryController.text.replaceAll(',', '').trim();

    if (name.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please enter worker name')));
      return;
    }

    // Monthly Salary မထည့်ထားပါက 0 အဖြစ် သိမ်းဆည်းမည်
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

    AppStateProvider.of(
      context,
    ).updateWorker(widget.worker.copyWith(name: name, monthlySalary: salary));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final currency = AppStateProvider.of(context).currency;

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Worker')),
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
                      'Worker Information',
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
            PrimaryButton(label: 'Save Changes', onPressed: _saveChanges),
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
