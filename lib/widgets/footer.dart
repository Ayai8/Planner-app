import 'package:flutter/material.dart';

enum TabItem {
  dashboard,
  planner,
  finance,
  health,
  profile,
}

class BottomNav extends StatelessWidget {
  final TabItem tab;
  final Function(TabItem) setTab;

  const BottomNav({
    super.key,
    required this.tab,
    required this.setTab,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      _NavItem(TabItem.dashboard, Icons.home, "Home"),
      _NavItem(TabItem.planner, Icons.calendar_month, "Planner"),
      _NavItem(TabItem.finance, Icons.account_balance_wallet, "Finance"),
      _NavItem(TabItem.health, Icons.favorite, "Health"),
      _NavItem(TabItem.profile, Icons.person, "Profile"),
    ];

    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFFFF), // Surface color
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: Colors.grey.withOpacity(.25),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.08),
                blurRadius: 20,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: items.map((item) {
              final active = item.id == tab;

              return Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => setTab(item.id),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: active
                          ? Colors.blue.withOpacity(.12)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          item.icon,
                          size: 22,
                          color: active
                              ? Colors.blue
                              : Colors.grey,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.label,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: active
                                ? Colors.blue
                                : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final TabItem id;
  final IconData icon;
  final String label;

  _NavItem(this.id, this.icon, this.label);
}