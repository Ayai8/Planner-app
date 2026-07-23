import 'package:flutter/material.dart';

class FinanceHeader extends StatelessWidget {
  final VoidCallback? onAddTransaction;
  final VoidCallback? onManageBalances;

  const FinanceHeader({
    super.key,
    this.onAddTransaction,
    this.onManageBalances,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left side
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Wallet balance",
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),

            SizedBox(height: 4),

            Text(
              "Finance",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        // Right side action buttons
        Row(
          children: [
            // Method Balances button
            GestureDetector(
              onTap: onManageBalances,
              child: Container(
                height: 42,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Row(
                  children: const [
                    Icon(
                      Icons.account_balance_wallet,
                      size: 18,
                      color: Colors.purple,
                    ),
                    SizedBox(width: 4),
                    Text(
                      "Balances",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 8),

            // Add Transaction (+) button
            GestureDetector(
              onTap: onAddTransaction,
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}