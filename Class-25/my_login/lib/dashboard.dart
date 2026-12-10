import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  final String userEmail;

  const DashboardPage({super.key, required this.userEmail});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF6FF),
      appBar: AppBar(
        title: const Text(
          "Pharmacy",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0F766E), Color(0xFF0284C7)],
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        actions: [
          // 3. Email Address in AppBar (Top Right, next to Logout) with Rounded Border & Background Color
          Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 165),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFF1E3A8A),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF93C5FD), width: 1.3),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.account_circle_rounded,
                    size: 15,
                    color: Color(0xFFBFDBFE),
                  ),
                  const SizedBox(width: 5),
                  Flexible(
                    child: Text(
                      userEmail,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Logout Button
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: "Logout",
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Pharmacy Dashboard",
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              "Medicines, purchases, sales, profits, losses, and settings.",
              style: TextStyle(fontSize: 13.5, color: Color(0xFF334155)),
            ),

            const SizedBox(height: 20),

            // Row 1: Medicines & Purchases
            Row(
              children: [
                Expanded(
                  child: pharmacyItemCard(
                    icon: Icons.medication_rounded,
                    title: "Medicines",
                    subtitle: "Inventory & stock",
                    startColor: const Color(0xFF2563EB),
                    endColor: const Color(0xFF3B82F6),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: pharmacyItemCard(
                    icon: Icons.shopping_cart_checkout_rounded,
                    title: "Purchases",
                    subtitle: "Suppliers & stock-in",
                    startColor: const Color(0xFF0D9488),
                    endColor: const Color(0xFF14B8A6),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Row 2: Sales & Profits
            Row(
              children: [
                Expanded(
                  child: pharmacyItemCard(
                    icon: Icons.point_of_sale_rounded,
                    title: "Sales",
                    subtitle: "Daily billing",
                    startColor: const Color(0xFF0284C7),
                    endColor: const Color(0xFF38BDF8),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: pharmacyItemCard(
                    icon: Icons.trending_up_rounded,
                    title: "Profits",
                    subtitle: "Net revenue",
                    startColor: const Color(0xFF16A34A),
                    endColor: const Color(0xFF22C55E),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Row 3: Losses & Settings
            Row(
              children: [
                Expanded(
                  child: pharmacyItemCard(
                    icon: Icons.trending_down_rounded,
                    title: "Losses",
                    subtitle: "Expired & damaged",
                    startColor: const Color(0xFFDC2626),
                    endColor: const Color(0xFFF87171),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: pharmacyItemCard(
                    icon: Icons.settings_rounded,
                    title: "Settings",
                    subtitle: "Preferences",
                    startColor: const Color(0xFF7C3AED),
                    endColor: const Color(0xFFA855F7),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget pharmacyItemCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color startColor,
    required Color endColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [startColor, endColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: startColor.withValues(alpha: 0.25),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.22),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 24, color: Colors.white),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 12.5,
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
        ],
      ),
    );
  }
}
