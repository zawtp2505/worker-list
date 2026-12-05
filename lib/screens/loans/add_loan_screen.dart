import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../state/app_state.dart';
import '../../widgets/common_widgets.dart';

class AddLoanScreen extends StatefulWidget {
  const AddLoanScreen({super.key});

  @override
  State<AddLoanScreen> createState() => _AddLoanScreenState();
}

class _AddLoanScreenState extends State<AddLoanScreen> {
  String? _selectedWorkerId;
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    // Runtime လက်ရှိရက်စွဲကို Default အဖြစ် သတ်မှတ်မည်
    _selectedDate = DateTime.now();
  }

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(now.year + 5, 12, 31),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _saveLoan() {
    final cleanAmount = _amountController.text.replaceAll(',', '').trim();
    final amount = double.tryParse(cleanAmount);

    if (_selectedWorkerId == null || amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a worker and enter a valid amount'),
        ),
      );
      return;
    }

    AppStateProvider.of(context).addLoan(
      _selectedWorkerId!,
      amount,
      _selectedDate,
      _noteController.text.trim(),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateProvider.of(context);
    final workers = appState.workers;
    final currency = appState.currency;

    return Scaffold(
      appBar: AppBar(title: const Text('Add Loan')),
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
                        Icons.account_balance_wallet,
                        color: AppColors.primaryGreen,
                        size: 40,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Center(
                    child: Text(
                      'New Loan Information',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  const FormFieldLabel(text: 'Worker Name', isRequired: true),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedWorkerId,
                    hint: const Text('Select worker'),
                    decoration: appInputDecoration(),
                    items: workers
                        .map(
                          (w) => DropdownMenuItem(
                            value: w.id,
                            child: Text(w.name),
                          ),
                        )
                        .toList(),
                    onChanged: (val) => setState(() => _selectedWorkerId = val),
                  ),
                  const SizedBox(height: 16),
                  const FormFieldLabel(text: 'Loan Amount', isRequired: true),
                  TextField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    decoration: appInputDecoration(
                      hintText: 'Enter amount ($currency)',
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
                  const SizedBox(height: 16),
                  const FormFieldLabel(text: 'Loan Date', isRequired: true),
                  InkWell(
                    onTap: _pickDate,
                    child: InputDecorator(
                      decoration: appInputDecoration(
                        suffixIcon: const Icon(
                          Icons.calendar_today_outlined,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      child: Text(
                        AppFormatters.formatDate(_selectedDate),
                        style: const TextStyle(
                          fontSize: 15,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const FormFieldLabel(
                    text: 'Note',
                    optionalText: '(Optional)',
                  ),
                  TextField(
                    controller: _noteController,
                    maxLines: 3,
                    decoration: appInputDecoration(hintText: 'Enter note...'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            PrimaryButton(label: 'Save Loan', onPressed: _saveLoan),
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
