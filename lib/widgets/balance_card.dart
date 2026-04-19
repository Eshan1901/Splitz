import 'package:flutter/material.dart';
import 'package:splitsmart/models/balance.dart';
import 'package:splitsmart/theme/app_theme.dart';

class BalanceCard extends StatelessWidget {

  const BalanceCard({
    Key? key,
    required this.balance,
    this.showAmount = true,
  }) : super(key: key);
  final Balance balance;
  final bool showAmount;

  @override
  Widget build(BuildContext context) {
    final isOwed = balance.isOwed;
    final absBalance = balance.balance.abs();

    return Card(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppTheme.dividerColor,
            width: 1,
          ),
          color: isOwed
              ? AppTheme.owedColor.withOpacity(0.05)
              : AppTheme.owesColor.withOpacity(0.05),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isOwed
                    ? AppTheme.owedColor.withOpacity(0.2)
                    : AppTheme.owesColor.withOpacity(0.2),
              ),
              child: Center(
                child: Icon(
                  isOwed ? Icons.arrow_downward : Icons.arrow_upward,
                  color: isOwed ? AppTheme.owedColor : AppTheme.owesColor,
                  size: 20,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    balance.userName,
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    isOwed
                        ? 'You owe ${balance.userName}'
                        : '${balance.userName} owes you',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            if (showAmount)
              Text(
                '₹${absBalance.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: isOwed ? AppTheme.owedColor : AppTheme.owesColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
