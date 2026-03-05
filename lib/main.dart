import 'package:flutter/material.dart';

// ── Panda Theme Colors ──────────────────────────────────────────────
class PandaColors {
  static const background    = Color(0xFFF5F5F0);
  static const surface       = Color(0xFFFFFFFF);
  static const pandaBlack    = Color(0xFF1A1A1A);
  static const bambooGreen   = Color(0xFF5A8A5A);
  static const bambooLight   = Color(0xFFD4EAC8);
  static const softGrey      = Color(0xFFE8E8E2);
  static const textPrimary   = Color(0xFF1A1A1A);
  static const textSecondary = Color(0xFF6B6B6B);
  static const amountRed     = Color(0xFFD64045);
}

// ── Part A: Reusable ExpenseItem Widget ─────────────────────────────
class ExpenseItem extends StatelessWidget {
  final String title;
  final String amount;
  final String date;

  const ExpenseItem({
    super.key,
    required this.title,
    required this.amount,
    required this.date,
  });

  // Smart emoji per title keyword
  String _getEmoji(String title) {
    final t = title.toLowerCase();
    if (t.contains('lunch') || t.contains('food') || t.contains('dinner') || t.contains('meal')) return '🍜';
    if (t.contains('coffee') || t.contains('drink')) return '☕';
    if (t.contains('jeep') || t.contains('fare') || t.contains('bus') || t.contains('transport')) return '🚌';
    if (t.contains('internet') || t.contains('wifi') || t.contains('bill')) return '📶';
    if (t.contains('grocery') || t.contains('groceries') || t.contains('market')) return '🛒';
    if (t.contains('rent')) return '🏠';
    if (t.contains('medicine') || t.contains('health')) return '💊';
    return '🐾';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      decoration: BoxDecoration(
        color: PandaColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            // Emoji avatar
            Container(
              width: 48, height: 48,
              decoration: BoxDecoration(
                color: PandaColors.bambooLight,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Text(_getEmoji(title), style: const TextStyle(fontSize: 22)),
              ),
            ),
            const SizedBox(width: 14),
            // Title + date
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                    style: const TextStyle(
                      color: PandaColors.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    )),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      const Text('🗓 ', style: TextStyle(fontSize: 11)),
                      Text(date,
                        style: const TextStyle(
                          color: PandaColors.textSecondary,
                          fontSize: 12,
                        )),
                    ],
                  ),
                ],
              ),
            ),
            // Amount chip
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: PandaColors.amountRed.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text('₱$amount',
                style: const TextStyle(
                  color: PandaColors.amountRed,
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                )),
            ),
          ],
        ),
      ),
    );
  }
}

void main() => runApp(MaterialApp(
  home: const ExpenseListUI(),
  debugShowCheckedModeBanner: false,
  theme: ThemeData(
    scaffoldBackgroundColor: PandaColors.background,
    fontFamily: 'Georgia',
    colorScheme: const ColorScheme.light(
      primary: PandaColors.pandaBlack,
      secondary: PandaColors.bambooGreen,
    ),
  ),
));

class ExpenseListUI extends StatefulWidget {
  const ExpenseListUI({super.key});

  @override
  State<ExpenseListUI> createState() => _ExpenseListUIState();
}

class _ExpenseListUIState extends State<ExpenseListUI> {
  List<Map<String, String>> expenses = [
    {"title": "Internet Bill", "amount": "1500", "date": "Mar 06"},
    {"title": "Lunch",         "amount": "120",  "date": "Mar 06"},
    {"title": "Jeepney",       "amount": "15",   "date": "Mar 06"},
    {"title": "Coffee",        "amount": "85",   "date": "Mar 07"},
    {"title": "Groceries",     "amount": "450",  "date": "Mar 08"},
  ];

  int get _total => expenses.fold(0, (sum, e) => sum + int.parse(e['amount']!));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ── Panda App Bar ──
          SliverAppBar(
            expandedHeight: 185,
            pinned: true,
            backgroundColor: PandaColors.pandaBlack,
            actions: [
              IconButton(
                icon: const Icon(Icons.delete_sweep_rounded, color: Colors.white70),
                tooltip: 'Clear all',
                onPressed: () => setState(() => expenses.clear()),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: PandaColors.pandaBlack,
                child: Stack(
                  children: [
                    Positioned(right: 16, top: 16,
                      child: Text('🎋',
                        style: TextStyle(fontSize: 60, color: Colors.white.withOpacity(0.07)))),
                    Positioned(right: 68, bottom: 10,
                      child: Text('🎋',
                        style: TextStyle(fontSize: 38, color: Colors.white.withOpacity(0.04)))),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 24),
                          Container(
                            width: 62, height: 62,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [BoxShadow(
                                color: Colors.black.withOpacity(0.25),
                                blurRadius: 10, offset: const Offset(0, 4))],
                            ),
                            child: const Center(child: Text('🐼', style: TextStyle(fontSize: 34))),
                          ),
                          const SizedBox(height: 8),
                          const Text('Expense List',
                            style: TextStyle(color: Colors.white, fontSize: 20,
                              fontWeight: FontWeight.w700, letterSpacing: 0.8)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          if (expenses.isNotEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [PandaColors.bambooGreen, Color(0xFF3D6E3D)],
                      begin: Alignment.topLeft, end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [BoxShadow(
                      color: PandaColors.bambooGreen.withOpacity(0.3),
                      blurRadius: 12, offset: const Offset(0, 4))],
                  ),
                  child: Row(
                    children: [
                      const Text('🎍', style: TextStyle(fontSize: 24)),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Total Spent',
                            style: TextStyle(color: Colors.white70, fontSize: 12, letterSpacing: 0.5)),
                          Text('₱$_total',
                            style: const TextStyle(color: Colors.white,
                              fontSize: 22, fontWeight: FontWeight.w800)),
                        ],
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text('${expenses.length} items',
                          style: const TextStyle(color: Colors.white,
                            fontSize: 12, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          if (expenses.isNotEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 14, 24, 6),
                child: Row(children: [
                  const Text('🐾', style: TextStyle(fontSize: 13)),
                  const SizedBox(width: 6),
                  Text('Recent Expenses',
                    style: TextStyle(
                      color: PandaColors.textSecondary,
                      fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1.1)),
                ]),
              ),
            ),

          if (expenses.isEmpty)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 110, height: 110,
                      decoration: const BoxDecoration(
                        color: PandaColors.bambooLight,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(child: Text('🐼', style: TextStyle(fontSize: 56))),
                    ),
                    const SizedBox(height: 18),
                    const Text('No expenses yet',
                      style: TextStyle(color: PandaColors.textPrimary,
                        fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 6),
                    Text('Tap 🐾 below to add one',
                      style: TextStyle(color: PandaColors.textSecondary.withOpacity(0.7), fontSize: 13)),
                  ],
                ),
              ),
            )
          else

            SliverPadding(
              padding: const EdgeInsets.only(bottom: 100),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => ExpenseItem(
                    title:  expenses[index]['title']!,
                    amount: expenses[index]['amount']!,
                    date:   expenses[index]['date']!,
                  ),
                  childCount: expenses.length,
                ),
              ),
            ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: PandaColors.pandaBlack,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        icon: const Text('🐾', style: TextStyle(fontSize: 18)),
        label: const Text('Add Expense',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, letterSpacing: 0.4)),
        onPressed: () {},
      ),
    );
  }
}