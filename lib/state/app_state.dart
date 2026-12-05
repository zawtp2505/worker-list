import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/loan_model.dart';
import '../models/worker_model.dart';

class AppState extends ChangeNotifier {
  static const String _storageKey = 'worker_list_app_data_v1';

  String _currency = 'THB';
  String get currency => _currency;

  final List<Worker> _workers = [];
  final List<Loan> _loans = [];

  List<Worker> get workers => List.unmodifiable(_workers);

  List<Loan> get allLoans {
    final sorted = List<Loan>.from(_loans);
    sorted.sort((a, b) => b.date.compareTo(a.date));
    return sorted;
  }

  /// App စဖွင့်ချိန်တွင် Local Storage မှ Data များ ပြန်ဖတ်ရန်
  Future<void> loadFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedJson = prefs.getString(_storageKey);

    if (savedJson != null && savedJson.isNotEmpty) {
      final restored = _applyJsonData(savedJson);
      if (restored) {
        notifyListeners();
        return;
      }
    }

    // ပထမဆုံးအကြိမ် App ဖွင့်ချိန် (သိမ်းထားတာ မရှိသေးချိန်) တွင် Default Data ထည့်ပေးရန်
    _loadDefaultMockData();
    await _saveToStorage();
    notifyListeners();
  }

  void _loadDefaultMockData() {
    _currency = 'THB';
    _workers
      ..clear()
      ..addAll([
        const Worker(id: '1', name: 'Min Min', monthlySalary: 12000),
        const Worker(id: '2', name: 'Mg Mg', monthlySalary: 12000),
        const Worker(id: '3', name: 'Tun Tun', monthlySalary: 12000),
      ]);

    _loans
      ..clear()
      ..addAll([
        Loan(
          id: 'l1',
          workerId: '1',
          amount: 1000,
          date: DateTime(2026, 12, 4),
          note: 'Personal expenses',
        ),
        Loan(
          id: 'l2',
          workerId: '2',
          amount: 2000,
          date: DateTime(2026, 12, 3),
          note: 'Family support',
        ),
        Loan(
          id: 'l3',
          workerId: '3',
          amount: 1000,
          date: DateTime(2026, 12, 2),
          note: 'Medical bill',
        ),
        Loan(
          id: 'l4',
          workerId: '3',
          amount: 2500,
          date: DateTime(2026, 12, 1),
          note: 'Home repair',
        ),
        Loan(
          id: 'l5',
          workerId: '2',
          amount: 3000,
          date: DateTime(2026, 11, 30),
          note: '',
        ),
        Loan(
          id: 'l6',
          workerId: '1',
          amount: 2000,
          date: DateTime(2026, 11, 25),
          note: 'Advance salary',
        ),
        Loan(
          id: 'l7',
          workerId: '1',
          amount: 1000,
          date: DateTime(2026, 11, 10),
          note: '',
        ),
      ]);
  }

  /// Data ပြောင်းလဲမှုတိုင်း SharedPreferences ထဲသို့ သိမ်းဆည်းရန်
  Future<void> _saveToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, exportBackupJson());
  }

  Worker? getWorkerById(String id) {
    try {
      return _workers.firstWhere((w) => w.id == id);
    } catch (_) {
      return null;
    }
  }

  List<Loan> getLoansForWorker(String workerId) {
    return allLoans.where((l) => l.workerId == workerId).toList();
  }

  double getTotalLoansForWorker(String workerId) {
    return _loans
        .where((l) => l.workerId == workerId)
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  void setCurrency(String newCurrency) {
    _currency = newCurrency;
    _saveToStorage();
    notifyListeners();
  }

  void addWorker(String name, double salary) {
    _workers.add(
      Worker(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        monthlySalary: salary,
      ),
    );
    _saveToStorage();
    notifyListeners();
  }

  void updateWorker(Worker updated) {
    final index = _workers.indexWhere((w) => w.id == updated.id);
    if (index != -1) {
      _workers[index] = updated;
      _saveToStorage();
      notifyListeners();
    }
  }

  void deleteWorker(String workerId) {
    _workers.removeWhere((w) => w.id == workerId);
    _loans.removeWhere((l) => l.workerId == workerId);
    _saveToStorage();
    notifyListeners();
  }

  void addLoan(String workerId, double amount, DateTime date, String note) {
    _loans.add(
      Loan(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        workerId: workerId,
        amount: amount,
        date: date,
        note: note,
      ),
    );
    _saveToStorage();
    notifyListeners();
  }

  void updateLoan(Loan updated) {
    final index = _loans.indexWhere((l) => l.id == updated.id);
    if (index != -1) {
      _loans[index] = updated;
      _saveToStorage();
      notifyListeners();
    }
  }

  void deleteLoan(String loanId) {
    _loans.removeWhere((l) => l.id == loanId);
    _saveToStorage();
    notifyListeners();
  }

  String exportBackupJson() {
    final data = {
      'currency': _currency,
      'workers': _workers.map((w) => w.toJson()).toList(),
      'loans': _loans.map((l) => l.toJson()).toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(data);
  }

  bool restoreBackupJson(String jsonString) {
    final success = _applyJsonData(jsonString);
    if (success) {
      _saveToStorage();
      notifyListeners();
    }
    return success;
  }

  bool _applyJsonData(String jsonString) {
    try {
      final decoded = jsonDecode(jsonString) as Map<String, dynamic>;
      final restoredWorkers = (decoded['workers'] as List)
          .map((e) => Worker.fromJson(e as Map<String, dynamic>))
          .toList();
      final restoredLoans = (decoded['loans'] as List)
          .map((e) => Loan.fromJson(e as Map<String, dynamic>))
          .toList();

      _currency = (decoded['currency'] as String?) ?? 'THB';
      _workers
        ..clear()
        ..addAll(restoredWorkers);
      _loans
        ..clear()
        ..addAll(restoredLoans);
      return true;
    } catch (_) {
      return false;
    }
  }
}

class AppStateProvider extends InheritedNotifier<AppState> {
  const AppStateProvider({
    super.key,
    required AppState state,
    required super.child,
  }) : super(notifier: state);

  static AppState of(BuildContext context) {
    final provider = context
        .dependOnInheritedWidgetOfExactType<AppStateProvider>();
    assert(provider != null, 'No AppStateProvider found in context');
    return provider!.notifier!;
  }
}
