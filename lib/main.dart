import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const BudgetApp());
}

class BudgetApp extends StatelessWidget {
  const BudgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Masrofi - مصروفي',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        brightness: Brightness.dark,
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal[300]!, Colors.teal[700]!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: Center(
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(30),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.account_balance_wallet,
                                size: 100,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 40),
                            const Text(
                              'مصروفي',
                              style: TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 2,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Masrofi',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w300,
                                color: Colors.white,
                                letterSpacing: 3,
                              ),
                            ),
                            const SizedBox(height: 20),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 30, vertical: 10),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: const Text(
                                'إدارة ميزانيتك بكل سهولة',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            const SizedBox(height: 60),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => const BudgetHome()),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.teal[700],
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 60, vertical: 20),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                elevation: 8,
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'ابدأ الآن',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Icon(Icons.arrow_forward, size: 24),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      children: [
                        Text(
                          'Developed by the programmer',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white.withOpacity(0.8),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Malik El-Bialy',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              '💻',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// الأيقونات اللي المستخدم يقدر يختار منها. القائمة ثابتة عشان نحفظ رقم الأيقونة بس
/// (حفظ IconData نفسها بيكسر الـ release build بسبب icon tree-shaking).
const List<IconData> kPickerIcons = [
  Icons.restaurant,
  Icons.local_cafe,
  Icons.directions_bus,
  Icons.movie,
  Icons.shopping_cart,
  Icons.home,
  Icons.phone,
  Icons.fitness_center,
  Icons.medical_services,
  Icons.school,
  Icons.pets,
  Icons.sports_soccer,
];
const List<IconData> kAllIcons = [Icons.shopping_bag, ...kPickerIcons];

int _iconToIndex(IconData icon) {
  final i = kAllIcons.indexOf(icon);
  return i < 0 ? 0 : i;
}

IconData _iconFromIndex(Object? i) =>
    (i is int && i >= 0 && i < kAllIcons.length) ? kAllIcons[i] : kAllIcons[0];

/// يقبل الأرقام العربية (١٢٣) والفاصلة العشرية، ويرجع null لو المدخل مش رقم صالح.
double? parseAmount(String raw) {
  const arabicDigits = '٠١٢٣٤٥٦٧٨٩';
  var text = raw.trim().replaceAll('٫', '.').replaceAll(',', '.');
  for (var d = 0; d < arabicDigits.length; d++) {
    text = text.replaceAll(arabicDigits[d], '$d');
  }
  final value = double.tryParse(text);
  return (value == null || value.isNaN || value < 0) ? null : value;
}

class Expense {
  String name;
  double amount;
  bool isEssential;
  IconData icon;
  DateTime date;

  Expense(this.name, this.amount, this.isEssential,
      {this.icon = Icons.shopping_bag, DateTime? date})
      : date = date ?? DateTime.now();

  Map<String, Object?> toJson() => {
        'name': name,
        'amount': amount,
        'essential': isEssential,
        'icon': _iconToIndex(icon),
        'date': date.toIso8601String(),
      };

  factory Expense.fromJson(Map<String, dynamic> j) => Expense(
        j['name'] as String? ?? '',
        (j['amount'] as num?)?.toDouble() ?? 0,
        j['essential'] as bool? ?? true,
        icon: _iconFromIndex(j['icon']),
        date: DateTime.tryParse(j['date'] as String? ?? ''),
      );
}

class QuickExpense {
  String name;
  double amount;
  bool isEssential;
  IconData icon;

  QuickExpense(this.name, this.amount, this.isEssential, this.icon);

  Map<String, Object?> toJson() => {
        'name': name,
        'amount': amount,
        'essential': isEssential,
        'icon': _iconToIndex(icon),
      };

  factory QuickExpense.fromJson(Map<String, dynamic> j) => QuickExpense(
        j['name'] as String? ?? '',
        (j['amount'] as num?)?.toDouble() ?? 0,
        j['essential'] as bool? ?? false,
        _iconFromIndex(j['icon']),
      );
}

class BudgetHome extends StatefulWidget {
  const BudgetHome({super.key});

  @override
  State<BudgetHome> createState() => _BudgetHomeState();
}

class _BudgetHomeState extends State<BudgetHome> with TickerProviderStateMixin {
  final TextEditingController salaryController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  bool isEssential = true;
  List<Expense> expenses = [];
  List<QuickExpense> quickExpenses = [
    QuickExpense('الأكل من الخارج', 150, false, Icons.restaurant),
    QuickExpense('قهوة', 50, false, Icons.local_cafe),
    QuickExpense('مواصلات', 200, true, Icons.directions_bus),
    QuickExpense('ترفيه', 100, false, Icons.movie),
  ];

  late AnimationController _animationController;
  late TabController _tabController;
  String _sortBy = 'date';

  double get totalExpenses => expenses.fold(0, (sum, e) => sum + e.amount);
  double get salary => parseAmount(salaryController.text) ?? 0;
  double get remaining => salary - totalExpenses;
  double get savingsRate => salary == 0 ? 0 : (remaining / salary) * 100;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _tabController = TabController(length: 2, vsync: this);
    _restore();
  }

  // ---- الحفظ: كل تغيير بيتحفظ على الجهاز عشان البيانات متضيعش لما التطبيق يتقفل ----
  static const _storageKey = 'masrofi.v1';
  SharedPreferences? _prefs;
  bool _restored = false;

  Future<void> _restore() async {
    final prefs = await SharedPreferences.getInstance();
    _prefs = prefs;
    final raw = prefs.getString(_storageKey);
    if (raw != null) {
      try {
        final data = jsonDecode(raw) as Map<String, dynamic>;
        salaryController.text = data['salary'] as String? ?? '';
        expenses = [
          for (final e in data['expenses'] as List? ?? const [])
            Expense.fromJson(Map<String, dynamic>.from(e as Map))
        ];
        final savedQuick = data['quick'] as List?;
        if (savedQuick != null) {
          quickExpenses = [
            for (final q in savedQuick)
              QuickExpense.fromJson(Map<String, dynamic>.from(q as Map))
          ];
        }
      } catch (_) {
        // بيانات قديمة أو تالفة: نبدأ من جديد بدل ما التطبيق يقع
      }
    }
    _restored = true;
    if (mounted) super.setState(() {});
  }

  void _persist() {
    final prefs = _prefs;
    if (prefs == null || !_restored) return;
    prefs.setString(
      _storageKey,
      jsonEncode({
        'salary': salaryController.text,
        'expenses': [for (final e in expenses) e.toJson()],
        'quick': [for (final q in quickExpenses) q.toJson()],
      }),
    );
  }

  @override
  void setState(VoidCallback fn) {
    super.setState(fn);
    _persist();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _tabController.dispose();
    salaryController.dispose();
    nameController.dispose();
    amountController.dispose();
    super.dispose();
  }

  void addExpense(String name, double amount, bool essential,
      {IconData? icon}) {
    setState(() {
      expenses.add(
          Expense(name, amount, essential, icon: icon ?? Icons.shopping_bag));
    });
    _animationController.forward(from: 0);
  }

  void removeExpense(int index) {
    setState(() {
      expenses.removeAt(index);
    });
  }

  void editExpense(int index) {
    final expense = expenses[index];
    nameController.text = expense.name;
    amountController.text = expense.amount.toString();
    isEssential = expense.isEssential;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('تعديل المصروف'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'اسم المصروف',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'المبلغ',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<bool>(
              value: isEssential,
              decoration: const InputDecoration(
                labelText: 'النوع',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: true, child: Text('مصروف أساسي')),
                DropdownMenuItem(value: false, child: Text('مصروف فرعي')),
              ],
              onChanged: (value) {
                setState(() {
                  isEssential = value!;
                });
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                expenses[index].name = nameController.text;
                expenses[index].amount =
                    parseAmount(amountController.text) ?? expenses[index].amount;
                expenses[index].isEssential = isEssential;
              });
              nameController.clear();
              amountController.clear();
              Navigator.pop(context);
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }

  void editQuickExpense(int index) {
    final quick = quickExpenses[index];
    final nameCtrl = TextEditingController(text: quick.name);
    final amountCtrl = TextEditingController(text: quick.amount.toString());
    bool essential = quick.isEssential;
    IconData selectedIcon = quick.icon;

    const List<IconData> icons = kPickerIcons;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('تعديل المصروف السريع'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'اسم المصروف',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: amountCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'المبلغ',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<bool>(
                  value: essential,
                  decoration: const InputDecoration(
                    labelText: 'النوع',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: true, child: Text('مصروف أساسي')),
                    DropdownMenuItem(value: false, child: Text('مصروف فرعي')),
                  ],
                  onChanged: (value) {
                    setDialogState(() {
                      essential = value!;
                    });
                  },
                ),
                const SizedBox(height: 16),
                const Text('اختر أيقونة:',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: icons.map((icon) {
                    return InkWell(
                      onTap: () {
                        setDialogState(() {
                          selectedIcon = icon;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: selectedIcon == icon
                              ? Colors.teal[100]
                              : Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: selectedIcon == icon
                                ? Colors.teal
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: Icon(icon, size: 28),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                final amount = parseAmount(amountCtrl.text);
                if (nameCtrl.text.trim().isEmpty || amount == null) return;
                setState(() {
                  quickExpenses[index] = QuickExpense(
                    nameCtrl.text.trim(),
                    amount,
                    essential,
                    selectedIcon,
                  );
                });
                Navigator.pop(context);
              },
              child: const Text('حفظ'),
            ),
          ],
        ),
      ),
    );
  }

  void addNewQuickExpense() {
    final nameCtrl = TextEditingController();
    final amountCtrl = TextEditingController();
    bool essential = false;
    IconData selectedIcon = Icons.shopping_bag;

    const List<IconData> icons = kPickerIcons;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('إضافة مصروف سريع جديد'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'اسم المصروف',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: amountCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'المبلغ',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<bool>(
                  value: essential,
                  decoration: const InputDecoration(
                    labelText: 'النوع',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: true, child: Text('مصروف أساسي')),
                    DropdownMenuItem(value: false, child: Text('مصروف فرعي')),
                  ],
                  onChanged: (value) {
                    setDialogState(() {
                      essential = value!;
                    });
                  },
                ),
                const SizedBox(height: 16),
                const Text('اختر أيقونة:',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: icons.map((icon) {
                    return InkWell(
                      onTap: () {
                        setDialogState(() {
                          selectedIcon = icon;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: selectedIcon == icon
                              ? Colors.teal[100]
                              : Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: selectedIcon == icon
                                ? Colors.teal
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: Icon(icon, size: 28),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                final amount = parseAmount(amountCtrl.text);
                if (nameCtrl.text.trim().isNotEmpty && amount != null) {
                  setState(() {
                    quickExpenses.add(QuickExpense(
                      nameCtrl.text.trim(),
                      amount,
                      essential,
                      selectedIcon,
                    ));
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text('إضافة'),
            ),
          ],
        ),
      ),
    );
  }

  List<Expense> get sortedExpenses {
    final list = List<Expense>.from(expenses);
    switch (_sortBy) {
      case 'amount_high':
        list.sort((a, b) => b.amount.compareTo(a.amount));
        break;
      case 'amount_low':
        list.sort((a, b) => a.amount.compareTo(b.amount));
        break;
      case 'name':
        list.sort((a, b) => a.name.compareTo(b.name));
        break;
      default:
        list.sort((a, b) => b.date.compareTo(a.date));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          title: const Text(
            'مصروفي - Masrofi',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          elevation: 0,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.teal[400]!, Colors.teal[600]!],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.analytics_outlined),
              onPressed: () {
                _showStatisticsDialog();
              },
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _salaryCard(),
              const SizedBox(height: 16),
              _summaryCards(),
              const SizedBox(height: 16),
              _chartCard(),
              const SizedBox(height: 16),
              _tabSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _salaryCard() {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal[300]!, Colors.teal[600]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.account_balance_wallet,
                      color: Colors.white, size: 32),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: salaryController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
              decoration: const InputDecoration(
                labelText: 'الراتب الشهري',
                labelStyle: TextStyle(color: Colors.white70, fontSize: 16),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white54, width: 2),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white, width: 2),
                ),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryCards() {
    return Row(
      children: [
        Expanded(
          child: _statCard(
            'المصاريف',
            totalExpenses,
            Icons.arrow_downward,
            Colors.orange,
            Colors.orange[50]!,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _statCard(
            'المتبقي',
            remaining,
            Icons.savings_outlined,
            remaining >= 0 ? Colors.green : Colors.red,
            remaining >= 0 ? Colors.green[50]! : Colors.red[50]!,
          ),
        ),
      ],
    );
  }

  Widget _statCard(
      String label, double value, IconData icon, Color color, Color bgColor) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [bgColor, Colors.white],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value.toStringAsFixed(0),
              style: TextStyle(
                color: color,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chartCard() {
    double essential = expenses
        .where((e) => e.isEssential)
        .fold(0, (sum, e) => sum + e.amount);
    double secondary = totalExpenses - essential;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'توزيع المصاريف',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                if (salary > 0)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: savingsRate >= 20
                          ? Colors.green[100]
                          : Colors.orange[100],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          savingsRate >= 20
                              ? Icons.trending_up
                              : Icons.trending_down,
                          size: 16,
                          color:
                              savingsRate >= 20 ? Colors.green : Colors.orange,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'ادخار ${savingsRate.toStringAsFixed(1)}%',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: savingsRate >= 20
                                ? Colors.green
                                : Colors.orange,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _barChart('أساسي', essential, Colors.blue),
                _barChart('فرعي', secondary, Colors.orange),
                _barChart('متبقي', max(0, remaining), Colors.green),
              ],
            ),
            const SizedBox(height: 20),
            if (salary > 0) _progressIndicator(),
          ],
        ),
      ),
    );
  }

  Widget _barChart(String label, double value, Color color) {
    double maxHeight = 140;
    double total = max(salary, totalExpenses);
    double height = total == 0 ? 0 : (value / total) * maxHeight;

    return Column(
      children: [
        Text(
          value.toStringAsFixed(0),
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: max(height, 8),
          width: 60,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color, color.withOpacity(0.6)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.4),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          label,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _progressIndicator() {
    double percentage = salary == 0 ? 0 : (totalExpenses / salary).clamp(0, 1);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'نسبة الإنفاق من الراتب',
              style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500),
            ),
            Text(
              '${(percentage * 100).toStringAsFixed(1)}%',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: percentage > 0.8
                    ? Colors.red
                    : percentage > 0.6
                        ? Colors.orange
                        : Colors.green,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: LinearProgressIndicator(
            value: percentage,
            minHeight: 12,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation(
              percentage > 0.8
                  ? Colors.red
                  : percentage > 0.6
                      ? Colors.orange
                      : Colors.green,
            ),
          ),
        ),
      ],
    );
  }

  Widget _tabSection() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          TabBar(
            controller: _tabController,
            labelColor: Colors.teal,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.teal,
            indicatorWeight: 3,
            tabs: const [
              Tab(text: 'إضافة مصروف'),
              Tab(text: 'قائمة المصاريف'),
            ],
          ),
          SizedBox(
            height: 600,
            child: TabBarView(
              controller: _tabController,
              children: [
                _addExpenseTab(),
                _expensesListTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _addExpenseTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _expenseForm(),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'إضافة سريعة',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.add_circle_outline, color: Colors.teal),
                onPressed: addNewQuickExpense,
                tooltip: 'إضافة مصروف سريع جديد',
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...quickExpenses.asMap().entries.map((entry) {
            int index = entry.key;
            QuickExpense quick = entry.value;
            return _quickOptionCard(quick, index);
          }).toList(),
        ],
      ),
    );
  }

  Widget _expenseForm() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xff231a1a),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'إضافة مصروف جديد',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: nameController,
            decoration: InputDecoration(
              labelText: 'اسم المصروف',
              prefixIcon: const Icon(Icons.edit),
              filled: true,
              fillColor: Color(0xff000000),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'المبلغ',
              prefixIcon: const Icon(Icons.attach_money),
              filled: true,
              fillColor: Color(0xff000000),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: Color(0xff000000),
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: DropdownButton<bool>(
              value: isEssential,
              isExpanded: true,
              underline: const SizedBox(),
              items: const [
                DropdownMenuItem(
                  value: true,
                  child: Row(
                    children: [
                      Icon(Icons.star, color: Colors.blue, size: 20),
                      SizedBox(width: 8),
                      Text('مصروف أساسي'),
                    ],
                  ),
                ),
                DropdownMenuItem(
                  value: false,
                  child: Row(
                    children: [
                      Icon(Icons.star_border, color: Colors.orange, size: 20),
                      SizedBox(width: 8),
                      Text('مصروف فرعي'),
                    ],
                  ),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  isEssential = value!;
                });
              },
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                final amount = parseAmount(amountController.text);
                if (nameController.text.trim().isNotEmpty && amount != null) {
                  addExpense(
                    nameController.text.trim(),
                    amount,
                    isEssential,
                  );
                  nameController.clear();
                  amountController.clear();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_circle),
                  SizedBox(width: 8),
                  Text('إضافة المصروف',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickOptionCard(QuickExpense quick, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          addExpense(quick.name, quick.amount, quick.isEssential,
              icon: quick.icon);
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color:
                      quick.isEssential ? Colors.blue[100] : Colors.orange[100],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(quick.icon,
                    color: quick.isEssential ? Colors.blue : Colors.orange,
                    size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      quick.name,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      quick.isEssential ? 'أساسي' : 'فرعي',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Color(0xff000000),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${quick.amount.toStringAsFixed(0)} ريال',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.teal),
                ),
              ),
              const SizedBox(width: 8),
              PopupMenuButton(
                icon: const Icon(Icons.more_vert),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(Icons.edit, size: 20),
                        SizedBox(width: 8),
                        Text('تعديل'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(Icons.delete, size: 20, color: Colors.red),
                        SizedBox(width: 8),
                        Text('حذف', style: TextStyle(color: Colors.red)),
                      ],
                    ),
                  ),
                ],
                onSelected: (value) {
                  if (value == 'edit') {
                    editQuickExpense(index);
                  } else if (value == 'delete') {
                    setState(() {
                      quickExpenses.removeAt(index);
                    });
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _expensesListTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'إجمالي: ${expenses.length} مصروف',
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              PopupMenuButton<String>(
                icon: const Icon(Icons.sort),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                itemBuilder: (context) => [
                  const PopupMenuItem(
                      value: 'date', child: Text('ترتيب حسب التاريخ')),
                  const PopupMenuItem(
                      value: 'amount_high', child: Text('الأعلى سعراً')),
                  const PopupMenuItem(
                      value: 'amount_low', child: Text('الأقل سعراً')),
                  const PopupMenuItem(
                      value: 'name', child: Text('ترتيب أبجدي')),
                ],
                onSelected: (value) {
                  setState(() {
                    _sortBy = value;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (expenses.isEmpty)
            Container(
              padding: const EdgeInsets.all(40),
              child: Column(
                children: [
                  Icon(Icons.inbox_outlined, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'لا توجد مصاريف حتى الآن',
                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'ابدأ بإضافة مصاريفك من التبويب الأول',
                    style: TextStyle(color: Colors.grey[500], fontSize: 14),
                  ),
                ],
              ),
            )
          else
            ...sortedExpenses.asMap().entries.map((entry) {
              int index = expenses.indexOf(entry.value);
              Expense expense = entry.value;
              return _expenseCard(expense, index);
            }).toList(),
        ],
      ),
    );
  }

  Widget _expenseCard(Expense expense, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color:
                    expense.isEssential ? Colors.blue[100] : Colors.orange[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                expense.icon,
                color: expense.isEssential ? Colors.blue : Colors.orange,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    expense.name,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        expense.isEssential ? Icons.star : Icons.star_border,
                        size: 14,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        expense.isEssential ? 'أساسي' : 'فرعي',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                      const SizedBox(width: 12),
                      Icon(Icons.calendar_today,
                          size: 14, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        '${expense.date.day}/${expense.date.month}',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${expense.amount.toStringAsFixed(0)} ريال',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.teal,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    IconButton(
                      icon:
                          const Icon(Icons.edit, size: 20, color: Colors.blue),
                      onPressed: () => editExpense(index),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon:
                          const Icon(Icons.delete, size: 20, color: Colors.red),
                      onPressed: () => removeExpense(index),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showStatisticsDialog() {
    double essential = expenses
        .where((e) => e.isEssential)
        .fold(0, (sum, e) => sum + e.amount);
    double secondary = totalExpenses - essential;
    int essentialCount = expenses.where((e) => e.isEssential).length;
    int secondaryCount = expenses.length - essentialCount;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.bar_chart, color: Colors.teal),
            SizedBox(width: 8),
            Text('إحصائيات مفصلة'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _statRow('إجمالي المصاريف:', totalExpenses, Colors.orange),
            const Divider(),
            _statRow('المصاريف الأساسية:', essential, Colors.blue),
            Text('  عدد: $essentialCount',
                style: TextStyle(fontSize: 12, color: Colors.grey[600])),
            const SizedBox(height: 8),
            _statRow('المصاريف الفرعية:', secondary, Colors.orange),
            Text('  عدد: $secondaryCount',
                style: TextStyle(fontSize: 12, color: Colors.grey[600])),
            const Divider(),
            _statRow('الراتب المتبقي:', remaining,
                remaining >= 0 ? Colors.green : Colors.red),
            const SizedBox(height: 8),
            if (salary > 0)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color:
                      savingsRate >= 20 ? Colors.green[50] : Colors.orange[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('معدل الادخار:',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(
                      '${savingsRate.toStringAsFixed(1)}%',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: savingsRate >= 20 ? Colors.green : Colors.orange,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }

  Widget _statRow(String label, double value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(
            value.toStringAsFixed(0),
            style: TextStyle(
                fontWeight: FontWeight.bold, color: color, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
