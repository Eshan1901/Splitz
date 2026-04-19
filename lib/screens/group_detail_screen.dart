import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:splitsmart/models/group.dart';
import 'package:splitsmart/providers/expense_provider.dart';
import 'package:splitsmart/providers/group_provider.dart';
import 'package:splitsmart/screens/add_expense_screen.dart';
import 'package:splitsmart/screens/summary_screen.dart';
import 'package:splitsmart/services/settlement_service.dart';
import 'package:splitsmart/theme/app_theme.dart';
import 'package:splitsmart/widgets/custom_app_bar.dart';
import 'package:splitsmart/widgets/expense_item.dart';
import 'package:splitsmart/widgets/member_avatar.dart';

class GroupDetailScreen extends ConsumerWidget {

  const GroupDetailScreen({
    Key? key,
    required this.group,
  }) : super(key: key);
  final Group group;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expensesAsync = ref.watch(groupExpensesProvider(group.id));
    final groupAsync = ref.watch(groupProvider(group.id));

    return Scaffold(
      appBar: CustomAppBar(
        title: group.name,
        showBackButton: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              // Show summary
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SummaryScreen(group: group),
                ),
              );
            },
          ),
        ],
      ),
      backgroundColor: AppTheme.surfaceColor,
      body: expensesAsync.when(
        data: (expenses) => SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Members section
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Members (${group.members.length})',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 80,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: group.members.length,
                          itemBuilder: (context, index) {
                            final member = group.members[index];
                            return Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: Column(
                                children: [
                                  MemberAvatar(
                                    name: member.name,
                                    radius: 28,
                                  ),
                                  const SizedBox(height: 6),
                                  SizedBox(
                                    width: 56,
                                    child: Text(
                                      member.name,
                                      style:
                                          Theme.of(context).textTheme.bodySmall,
                                      textAlign: TextAlign.center,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                // Expenses section
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Expenses (${expenses.length})',
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          if (expenses.isNotEmpty)
                            Text(
                              'Total: ₹${expenses.fold<double>(0, (sum, e) => sum + e.amount).toStringAsFixed(2)}',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    color: AppTheme.primaryColor,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (expenses.isEmpty)
                        _EmptyExpensesState(
                          onAddExpense: () => _navigateToAddExpense(context),
                        )
                      else
                        Column(
                          children: List.generate(
                            expenses.length,
                            (index) {
                              final expense = expenses[index];
                              final paidBy = group.members
                                  .firstWhere((m) => m.id == expense.paidBy);

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: ExpenseItem(
                                  expense: expense,
                                  paidByName: paidBy.name,
                                  onDelete: () {
                                    ref
                                        .read(expensesProvider.notifier)
                                        .deleteExpense(expense.id);
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _navigateToAddExpense(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Expense'),
      ),
    );
  }

  void _navigateToAddExpense(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddExpenseScreen(group: group),
      ),
    );
  }
}

class _EmptyExpensesState extends StatelessWidget {

  const _EmptyExpensesState({required this.onAddExpense});
  final VoidCallback onAddExpense;

  @override
  Widget build(BuildContext context) => Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.primaryColor.withOpacity(0.1),
              ),
              child: Icon(
                Icons.receipt_long,
                size: 30,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'No Expenses Yet',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Add your first expense to get started',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: onAddExpense,
              icon: const Icon(Icons.add),
              label: const Text('Add Expense'),
            ),
          ],
        ),
      ),
    );
}
