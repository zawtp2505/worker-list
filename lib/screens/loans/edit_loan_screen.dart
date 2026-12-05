import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/formatters.dart';
import '../../models/loan_model.dart';
import '../../state/app_state.dart';
import '../../widgets/common_widgets.dart';

class EditLoanScreen extends StatefulWidget {
  final Loan loan;

  const EditLoanScreen({super.key, required this.loan});

  @override
  State<EditLoanScreen> createState() => _EditLoanScreenState();
}

class _EditLoanScreenState extends State<EditLoanScreen> {
  late String _selectedWorkerId;
  late TextEditingController _amountController;
  late TextEditingController _noteController;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedWorkerId = widget.loan.workerId;
    _amountController = TextEditingController(
      text: AppFormatters.formatNumber(widget.loan.amount),
    );
    _noteController = TextEditingController(text: widget.loan.note);
    _selectedDate = widget.loan.date;
  }

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _saveChanges() {
    final cleanAmount = _amountController.text.replaceAll(',', '').trim();
    final amount = double.tryParse(cleanAmount);

    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid amount')),
      );
      return;
    }

    AppStateProvider.of(context).updateLoan(
      widget.loan.copyWith(
        workerId: _selectedWorkerId,
        amount: amount,
        date: _selectedDate,
        note: _noteController.text.trim(),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateProvider.of(context);
    final workers = appState.workers;
    final currency = appState.currency;

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Loan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            AppCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        color: AppColors.softGreenBg,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.account_balance_wallet_outlined,
                        color: AppColors.primaryGreen,
                        size: 40,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Center(
                    child: Text(
                      'Edit Loan Information',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  const FormFieldLabel(text: 'Worker Name'),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedWorkerId,
                    decoration: appInputDecoration(),
                    items: workers
                        .map(
                          (w) => DropdownMenuItem(
                            value: w.id,
                            child: Text(w.name),
                          ),
                        )
                        .toList(),
                    onChanged: (val) {
                      if (val != null) setState(() => _selectedWorkerId = val);
                    },
                  ),
                  const SizedBox(height: 16),
                  const FormFieldLabel(text: 'Loan Amount'),
                  TextField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    decoration: appInputDecoration(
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
                  const FormFieldLabel(text: 'Loan Date'),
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
                    decoration: appInputDecoration(),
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
