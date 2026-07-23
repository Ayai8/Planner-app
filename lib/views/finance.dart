import 'package:flutter/material.dart';
import 'package:planner_app/widgets/finance/finacesavings.dart';
import 'package:planner_app/widgets/finance/financecard.dart';
import 'package:planner_app/widgets/finance/header.dart';
import 'package:planner_app/widgets/finance/spendingbycategory.dart/card.dart';

import 'package:planner_app/widgets/finance/transaction.dart';
import 'package:planner_app/widgets/finance/finance_forms.dart';
import 'package:planner_app/widgets/footer.dart';


class FinancePage extends StatefulWidget {
  const FinancePage({super.key});

  @override
  State<FinancePage> createState() => _FinancePageState();
}


class _FinancePageState extends State<FinancePage> {

  TabItem currentTab = TabItem.finance;

  // State for payment method balances (Cash, Wish Visa, OMT Visa)
  List<MethodBalanceItem> methodBalances = [
    MethodBalanceItem(
      id: "1",
      name: "Cash",
      balance: 2500.00,
      icon: Icons.payments,
      color: Colors.green,
    ),
    MethodBalanceItem(
      id: "2",
      name: "Wish Visa",
      balance: 4120.50,
      icon: Icons.credit_card,
      color: Colors.purple,
    ),
    MethodBalanceItem(
      id: "3",
      name: "OMT Visa",
      balance: 1800.00,
      icon: Icons.account_balance_wallet,
      color: Colors.orange,
    ),
  ];

  // State for transactions
  List<TransactionModel> transactions = [
    TransactionModel(
      id: "t1",
      title: "Whole Foods",
      category: "Groceries",
      amount: 48.20,
      isIncome: false,
      method: "Cash",
      date: DateTime.now(),
    ),
    TransactionModel(
      id: "t2",
      title: "Salary",
      category: "Income",
      amount: 4200.00,
      isIncome: true,
      method: "Wish Visa",
      date: DateTime.now(),
    ),
  ];

  void _openAddTransactionModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return AddTransactionSheet(
          methods: methodBalances,
          onSave: (newTx) {
            setState(() {
              transactions.insert(0, newTx);
              // Update method balance
              final matchingMethods = methodBalances.where(
                (m) => m.name.toLowerCase() == newTx.method.toLowerCase(),
              );
              if (matchingMethods.isNotEmpty) {
                final method = matchingMethods.first;
                if (newTx.isIncome) {
                  method.balance += newTx.amount;
                } else {
                  method.balance -= newTx.amount;
                }
              }
            });
          },
        );
      },
    );
  }

  void _openMethodBalancesModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return MethodBalancesSheet(
          methods: methodBalances,
          onMethodsUpdated: (updatedMethods) {
            setState(() {
              methodBalances = updatedMethods;
            });
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Calculate total balance
    final double totalBalance = methodBalances.fold(0.0, (sum, m) => sum + m.balance);

    return Scaffold(
      backgroundColor: const Color(0xffF8F9FC),

      body: Stack(
        children: [
          // Main page content
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                20,
                10,
                20,
                120,
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FinanceHeader(
                    onAddTransaction: _openAddTransactionModal,
                    onManageBalances: _openMethodBalancesModal,
                  ),

                  const SizedBox(height: 20),

                  const FinanceBalanceCard(),

                  const SizedBox(height: 16),

                  // Method Balances Bar / Card section
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Method Balances",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextButton.icon(
                              onPressed: _openMethodBalancesModal,
                              icon: const Icon(Icons.edit, size: 16),
                              label: const Text("Edit / Delete"),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: methodBalances.map((m) {
                              return Container(
                                margin: const EdgeInsets.only(right: 12),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: m.color.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: m.color.withOpacity(0.3)),
                                ),
                                child: Row(
                                  children: [
                                    Icon(m.icon, color: m.color, size: 18),
                                    const SizedBox(width: 8),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          m.name,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          "\$${m.balance.toStringAsFixed(2)}",
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: m.color,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  const FinanceSavingsCard(),

                  const SizedBox(height: 20),

                  const FinanceSpendingCard(),

                  const SizedBox(height: 20),

                  const FinanceTransactionSection(),
                ],
              ),
            ),
          ),

          // Floating Bottom Navigation
          BottomNav(
            tab: currentTab,
            setTab: (value) {
              setState(() {
                currentTab = value;
              });
            },
          ),
        ],
      ),
    );
  }
}