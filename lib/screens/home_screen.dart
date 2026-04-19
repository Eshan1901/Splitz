import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:splitsmart/models/group.dart';
import 'package:splitsmart/providers/group_provider.dart';
import 'package:splitsmart/providers/expense_provider.dart';
import 'package:splitsmart/screens/group_detail_screen.dart';
import 'package:splitsmart/services/settlement_service.dart';
import 'package:splitsmart/theme/app_theme.dart';
import 'package:splitsmart/widgets/custom_app_bar.dart';
import 'package:splitsmart/widgets/group_card.dart';
import 'create_group_dialog.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final groupsAsync = ref.watch(groupsProvider);

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'SplitSmart',
      ),
      backgroundColor: AppTheme.surfaceColor,
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(groupsProvider);
          // Give it a moment for the data to refresh
          await Future.delayed(const Duration(milliseconds: 200));
        },
        color: AppTheme.primaryColor,
        backgroundColor: AppTheme.cardBackgroundColor,
        child: groupsAsync.when(
          data: (groups) {
            if (groups.isEmpty) {
              return _EmptyState(onCreateGroup: () => _showCreateGroupDialog(context, ref));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: groups.length,
              itemBuilder: (context, index) {
                final group = groups[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _GroupCardWithBalance(
                    group: group,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => GroupDetailScreen(group: group),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          },
          loading: () => const Center(
            child: CircularProgressIndicator(
              color: AppTheme.primaryColor,
            ),
          ),
          error: (error, stack) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 48,
                  color: AppTheme.errorColor,
                ),
                const SizedBox(height: 16),
                Text(
                  'Error: $error',
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateGroupDialog(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('New Group'),
      ),
    );
  }

  void _showCreateGroupDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => CreateGroupDialog(
        onCreate: (groupName, memberNames) async {
          final groupsNotifier = ref.read(groupsProvider.notifier);
          await groupsNotifier.addGroup(groupName, memberNames);
          if (context.mounted) {
            Navigator.pop(context);
          }
        },
      ),
    );
  }
}



class _GroupCardWithBalance extends ConsumerWidget {

  const _GroupCardWithBalance({
    required this.group,
    required this.onTap,
  });
  final Group group;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expensesAsync = ref.watch(groupExpensesProvider(group.id));

    return expensesAsync.when(
      data: (expenses) {
        final balances = SettlementService.calculateBalances(group.members, expenses);
        double totalBalance = 0;
        for (final balance in balances) {
          totalBalance += balance.balance;
        }

        String balanceText = '₹${totalBalance.abs().toStringAsFixed(2)}';
        if (totalBalance > 0) {
          balanceText = '+$balanceText';
        } else if (totalBalance < 0) {
          balanceText = '-$balanceText';
        }

        return GestureDetector(
          onTap: onTap,
          child: GroupCard(
            group: group,
            onTap: onTap,
            totalBalance: balanceText,
          ),
        );
      },
      loading: () => GroupCard(
        group: group,
        onTap: onTap,
      ),
      error: (_, __) => GroupCard(
        group: group,
        onTap: onTap,
      ),
    );
  }
}

class _EmptyState extends StatefulWidget {
  const _EmptyState({required this.onCreateGroup});
  final VoidCallback onCreateGroup;

  @override
  State<_EmptyState> createState() => _EmptyStateState();
}

class _EmptyStateState extends State<_EmptyState> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ScaleTransition(
                scale: Tween<double>(begin: 0.9, end: 1.1)
                    .animate(CurvedAnimation(parent: _animationController, curve: Curves.easeInOut)),
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppTheme.primaryColor.withOpacity(0.2),
                        AppTheme.secondaryColor.withOpacity(0.2),
                      ],
                    ),
                    border: Border.all(
                      color: AppTheme.primaryColor.withOpacity(0.3),
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    Icons.groups_outlined,
                    size: 50,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'No Groups Yet',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  'Create a group to start splitting expenses with friends',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.textSecondary,
                        height: 1.5,
                      ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: widget.onCreateGroup,
                icon: const Icon(Icons.add_rounded),
                label: const Text('Create New Group'),
              ),
            ],
          ),
        ),
      );
}
