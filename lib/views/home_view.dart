import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../models/transaction_model.dart';

class HomeView extends StatelessWidget {
  final List<TransactionModel> transactions;

  const HomeView({
    super.key,
    required this.transactions,
  });

  @override
  Widget build(BuildContext context) {
    double totalIncome = 0;
    double totalExpense = 0;

    // Calculate income and expense
    for (var transaction in transactions) {
      if (transaction.isIncome) {
        totalIncome += transaction.amount;
      } else {
        totalExpense += transaction.amount;
      }
    }

    // Calculate remaining balance
    double totalBalance = totalIncome - totalExpense;

    return Padding(
      padding: const EdgeInsets.all(20),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Application title
          const Row(
            children: [
              Text(
                'Spend',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              Text(
                'Wise',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: AppColors.green,
                ),
              ),
            ],
          ),

          const Text(
            'Track your money smartly',
            style: TextStyle(
              color: AppColors.secondaryText,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 24),

          // Total balance card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(20),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.account_balance_wallet_outlined,
                      color: Colors.white,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Total Balance',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Text(
                  '₹${totalBalance.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                const Divider(color: Colors.white24),

                const SizedBox(height: 12),

                Row(
                  children: [
                    // Total income
                    Expanded(
                      child: Row(
                        children: [
                          const CircleAvatar(
                            radius: 18,
                            backgroundColor: AppColors.green,
                            child: Icon(
                              Icons.arrow_upward,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Income',
                                  style: TextStyle(
                                    color: Colors.white70,
                                  ),
                                ),

                                Text(
                                  '₹${totalIncome.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    color: Color(0xFF66D99A),
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 12),

                    // Total expense
                    Expanded(
                      child: Row(
                        children: [
                          const CircleAvatar(
                            radius: 18,
                            backgroundColor: Colors.white12,
                            child: Icon(
                              Icons.arrow_downward,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Expense',
                                  style: TextStyle(
                                    color: Colors.white70,
                                  ),
                                ),

                                Text(
                                  '₹${totalExpense.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          const Text(
            'Recent Transactions',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          // Recent transaction list
          Expanded(
            child: transactions.isEmpty
                ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 48,
                    color: AppColors.secondaryText,
                  ),

                  SizedBox(height: 12),

                  Text(
                    'No transactions yet',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 6),

                  Text(
                    'Add your first transaction',
                    style: TextStyle(
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),
            )
                : ListView.separated(
              padding: const EdgeInsets.only(bottom: 80),

              // Display only the last five added transactions
              itemCount: transactions.length > 5
                  ? 5
                  : transactions.length,

              separatorBuilder: (context, index) {
                return const Divider(
                  color: AppColors.border,
                );
              },

              itemBuilder: (context, index) {
                final transaction = transactions[index];

                return ListTile(
                  contentPadding: EdgeInsets.zero,

                  leading: Container(
                    padding: const EdgeInsets.all(12),

                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Icon(
                      transaction.isIncome
                          ? Icons.arrow_upward
                          : Icons.arrow_downward,
                      color: AppColors.primary,
                    ),
                  ),

                  title: Text(
                    transaction.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  subtitle: Text(transaction.category),

                  trailing: Text(
                    '${transaction.isIncome ? "+" : "-"}₹${transaction.amount.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: transaction.isIncome
                          ? AppColors.green
                          : AppColors.primary,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}