import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../models/transaction_model.dart';

class HistoryView extends StatelessWidget {
  final List<TransactionModel> transactions;

  const HistoryView({
    super.key,
    required this.transactions,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Screen title
          const Text(
            'Transactions',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),

          const Text(
            'Manage your money activity',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.secondaryText,
            ),
          ),

          const SizedBox(height: 24),

          // Transaction count card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
            ),

            child: Row(
              children: [
                const CircleAvatar(
                  radius: 24,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.receipt_long_outlined,
                    color: AppColors.primary,
                  ),
                ),

                const SizedBox(width: 16),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total Transactions',
                      style: TextStyle(
                        color: AppColors.secondaryText,
                      ),
                    ),

                    Text(
                      '${transactions.length}',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          const Text(
            'All Transactions',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          // Display all transactions
          Expanded(
            child: transactions.isEmpty
                ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.history,
                    size: 48,
                    color: AppColors.secondaryText,
                  ),

                  SizedBox(height: 12),

                  Text(
                    'No transaction history',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 6),

                  Text(
                    'Your transactions will appear here',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),
            )
                : ListView.separated(
              padding: const EdgeInsets.only(bottom: 80),

              itemCount: transactions.length,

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

                  subtitle: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(transaction.category),

                      Text(
                        '${transaction.date.day}/${transaction.date.month}/${transaction.date.year}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ],
                  ),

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