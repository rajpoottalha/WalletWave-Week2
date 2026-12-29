import 'package:flutter/material.dart';
import 'package:wallet_wave/widgetes/balance_card.dart';
import 'package:wallet_wave/widgetes/transaction_tile.dart';
import '../data/sample_transactions.dart';
import '../models/transaction.dart';
import 'transaction_form_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late List<TransactionItem> _transactions;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _transactions = List<TransactionItem>.from(sampleTransactions);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  double _calculateTotal(List<TransactionItem> items, TransactionType type) {
    return items
        .where((tx) => tx.type == type)
        .fold(0.0, (sum, tx) => sum + tx.amount);
  }

  List<TransactionItem> get _filteredTransactions {
    if (_searchQuery.trim().isEmpty) return _transactions;
    final query = _searchQuery.toLowerCase();
    return _transactions
        .where((tx) => tx.title.toLowerCase().contains(query))
        .toList();
  }

  Future<void> _openForm({TransactionItem? existing}) async {
    final result = await Navigator.push<TransactionItem>(
      context,
      MaterialPageRoute(
        builder: (_) => TransactionFormScreen(existingTransaction: existing),
      ),
    );

    if (result == null) return;

    setState(() {
      if (existing != null) {
        final index = _transactions.indexWhere((tx) => tx.id == existing.id);
        if (index != -1) {
          _transactions[index] = result;
        }
      } else {
        _transactions.insert(0, result);
      }
    });
  }

  void _deleteTransaction(TransactionItem tx) {
    final originalIndex = _transactions.indexWhere((item) => item.id == tx.id);
    if (originalIndex == -1) return;

    setState(() {
      _transactions.removeAt(originalIndex);
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Deleted "${tx.title}"'),
        duration: const Duration(seconds: 4),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () {
            setState(() {
              _transactions.insert(originalIndex, tx);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalIncome = _calculateTotal(_transactions, TransactionType.income);
    final totalExpense =
        _calculateTotal(_transactions, TransactionType.expense);
    final totalBalance = totalIncome - totalExpense;
    final visibleTransactions = _filteredTransactions;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8FAFC),
        elevation: 0,
        title: const Text(
          'WalletWave',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF0F172A),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(),
        backgroundColor: const Color(0xFF203A43),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            BalanceCard(
              totalBalance: totalBalance,
              totalIncome: totalIncome,
              totalExpense: totalExpense,
            ),
            const SizedBox(height: 16),

            // Live Search Bar
            TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() => _searchQuery = value);
              },
              decoration: InputDecoration(
                hintText: 'Search transactions by title...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
              ),
            ),
            const SizedBox(height: 18),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Transactions',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A),
                  ),
                ),
                Text(
                  '${visibleTransactions.length} items',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Expanded(
              child: visibleTransactions.isEmpty
                  ? Center(
                      child: Text(
                        _searchQuery.isEmpty
                            ? 'No transactions yet. Tap + Add to create one.'
                            : 'No transactions match "$_searchQuery".',
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    )
                  : ListView.builder(
                      itemCount: visibleTransactions.length,
                      padding: const EdgeInsets.only(bottom: 80),
                      itemBuilder: (context, index) {
                        final tx = visibleTransactions[index];
                        return Dismissible(
                          key: ValueKey(tx.id),
                          direction: DismissDirection.endToStart,
                          onDismissed: (_) => _deleteTransaction(tx),
                          background: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.only(right: 20),
                            alignment: Alignment.centerRight,
                            decoration: BoxDecoration(
                              color: const Color(0xFFDC2626),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.delete_rounded,
                              color: Colors.white,
                            ),
                          ),
                          child: TransactionTile(
                            transaction: tx,
                            onTap: () => _openForm(existing: tx),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}