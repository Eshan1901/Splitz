import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:splitsmart/models/expense.dart';
import 'package:splitsmart/models/group.dart';
import 'package:splitsmart/providers/expense_provider.dart';
import 'package:splitsmart/theme/app_theme.dart';
import 'package:splitsmart/widgets/custom_app_bar.dart';

class AddExpenseScreen extends ConsumerStatefulWidget {

  const AddExpenseScreen({
    Key? key,
    required this.group,
  }) : super(key: key);
  final Group group;

  @override
  ConsumerState<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends ConsumerState<AddExpenseScreen> {
  late TextEditingController _descriptionController;
  late TextEditingController _amountController;
  
  String? _selectedPaidBy;
  final Set<String> _selectedSplitAmong = {};
  ExpenseCategory _selectedCategory = ExpenseCategory.other;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _descriptionController = TextEditingController();
    _amountController = TextEditingController();
    
    // Default: paid by first member, split among all
    if (widget.group.members.isNotEmpty) {
      _selectedPaidBy = widget.group.members[0].id;
      for (final member in widget.group.members) {
        _selectedSplitAmong.add(member.id);
      }
    }
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _addExpense() async {
    final description = _descriptionController.text.trim();
    final amountStr = _amountController.text.trim();

    if (description.isEmpty || amountStr.isEmpty || _selectedPaidBy == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    if (_selectedSplitAmong.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select at least one person to split with')),
      );
      return;
    }

    final amount = double.tryParse(amountStr);
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid amount')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await ref.read(expensesProvider.notifier).addExpense(
            widget.group.id,
            description,
            amount,
            _selectedPaidBy!,
            _selectedSplitAmong.toList(),
            _selectedCategory,
          );

      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: const CustomAppBar(
        title: 'Add Expense',
        showBackButton: true,
      ),
      backgroundColor: AppTheme.surfaceColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Description
              TextField(
                controller: _descriptionController,
                decoration: InputDecoration(
                  labelText: 'Description',
                  hintText: 'e.g., Dinner, Gas, Movie tickets',
                  prefixIcon: const Icon(Icons.edit),
                ),
              ),
              const SizedBox(height: 16),

              // Amount
              TextField(
                controller: _amountController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Amount',
                  hintText: '0.00',
                  prefixIcon: const Icon(Icons.currency_rupee),
                ),
              ),
              const SizedBox(height: 16),

              // Category
              Text(
                'Category',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ExpenseCategory.values.map((category) {
                  final isSelected = _selectedCategory == category;
                  return ChoiceChip(
                    label: Text('${category.icon} ${category.displayName}'),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                    selectedColor: AppTheme.primaryColor.withOpacity(0.3),
                    backgroundColor: AppTheme.surfaceColor,
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              // Paid by
              Text(
                'Paid By',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              DropdownButton<String>(
                value: _selectedPaidBy,
                isExpanded: true,
                items: widget.group.members.map((member) {
                  return DropdownMenuItem(
                    value: member.id,
                    child: Text(member.name),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedPaidBy = value;
                  });
                },
              ),
              const SizedBox(height: 24),

              // Split among
              Text(
                'Split Among',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppTheme.dividerColor),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: widget.group.members.map((member) {
                    final isSelected = _selectedSplitAmong.contains(member.id);
                    return CheckboxListTile(
                      title: Text(member.name),
                      value: isSelected,
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            _selectedSplitAmong.add(member.id);
                          } else {
                            _selectedSplitAmong.remove(member.id);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),

              // Add button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _addExpense,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Add Expense'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
}
