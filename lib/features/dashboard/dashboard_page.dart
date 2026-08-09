import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // ============================================================
      // BODY
      // ============================================================
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ============================================================
            // HEADER
            // ============================================================
            SliverToBoxAdapter(child: _buildHeader()),

            // ============================================================
            // SUMMARY CARDS
            // ============================================================
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              sliver: SliverToBoxAdapter(child: _buildSummaryCards()),
            ),

            // ============================================================
            // WEEKLY REVENUE TITLE
            // ============================================================
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
              sliver: SliverToBoxAdapter(
                child: _buildSectionHeader('Weekly Revenue', 'This Week'),
              ),
            ),

            // ============================================================
            // WEEKLY REVENUE CHART
            // ============================================================
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              sliver: SliverToBoxAdapter(child: _buildRevenueChart()),
            ),

            // ============================================================
            // RECENT ACTIVITY TITLE
            // ============================================================
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
              sliver: SliverToBoxAdapter(
                child: _buildSectionHeader(
                  'Recent Activity',
                  'VIEW ALL ACTIVITY',
                ),
              ),
            ),

            // ============================================================
            // RECENT ACTIVITY
            // ============================================================
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              sliver: SliverToBoxAdapter(child: _buildRecentActivity()),
            ),

            // ============================================================
            // LOW STOCK TITLE
            // ============================================================
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
              sliver: SliverToBoxAdapter(
                child: _buildSectionHeader(
                  'Low Stock Products',
                  'VIEW INVENTORY',
                ),
              ),
            ),

            // ============================================================
            // LOW STOCK PRODUCTS
            // ============================================================
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
              sliver: SliverToBoxAdapter(child: _buildLowStockProducts()),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _buildHeader() {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.90),
        border: Border(
          bottom: BorderSide(
            color: AppColors.outlineVariant.withValues(alpha: 0.35),
          ),
        ),
      ),
      child: Row(
        children: [
          // ============================================================
          // PROFILE ICON
          // ============================================================
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary.withValues(alpha: 0.10),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.15),
              ),
            ),
            child: const Icon(
              Icons.person_rounded,
              color: AppColors.primary,
              size: 25,
            ),
          ),

          const SizedBox(width: 12),

          // ============================================================
          // TITLE
          // ============================================================
          const Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MADURA STORE',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.deepBlue,
                    letterSpacing: -0.3,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Smart Business Management',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          // ============================================================
          // NOTIFICATION
          // ============================================================
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppColors.outlineVariant.withValues(alpha: 0.45),
              ),
            ),
            child: Stack(
              children: [
                const Center(
                  child: Icon(
                    Icons.notifications_none_rounded,
                    color: AppColors.deepBlue,
                    size: 23,
                  ),
                ),

                Positioned(
                  right: 9,
                  top: 8,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: AppColors.error,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SUMMARY CARDS
  // ============================================================

  Widget _buildSummaryCards() {
    return Column(
      children: [
        const _SummaryCard(
          label: 'OMZET HARI INI',
          value: 'Rp 12.500.000',
          icon: Icons.account_balance_wallet_rounded,
          iconColor: AppColors.primary,
        ),

        const SizedBox(height: 14),

        const _SummaryCard(
          label: 'PENJUALAN BULAN INI',
          value: '145 Units',
          icon: Icons.shopping_cart_rounded,
          iconColor: AppColors.secondary,
        ),

        const SizedBox(height: 14),

        const _ProfitCard(),
      ],
    );
  }

  // ============================================================
  // SECTION HEADER
  // ============================================================

  Widget _buildSectionHeader(String title, String action) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: AppColors.deepBlue,
              letterSpacing: -0.4,
            ),
          ),
        ),

        Text(
          action,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            color: AppColors.primary,
            letterSpacing: 0.4,
          ),
        ),
      ],
    );
  }

  // ============================================================
  // WEEKLY REVENUE
  // ============================================================

  Widget _buildRevenueChart() {
    return Container(
      height: 250,
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.30),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.04),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: const [
                _RevenueBar(day: 'Mon', value: 0.45, amount: '8.2M'),
                _RevenueBar(day: 'Tue', value: 0.68, amount: '12.4M'),
                _RevenueBar(day: 'Wed', value: 0.52, amount: '9.5M'),
                _RevenueBar(day: 'Thu', value: 0.82, amount: '15.1M'),
                _RevenueBar(
                  day: 'Fri',
                  value: 1.00,
                  amount: '18.4M',
                  highlighted: true,
                ),
                _RevenueBar(day: 'Sat', value: 0.73, amount: '13.4M'),
                _RevenueBar(day: 'Sun', value: 0.60, amount: '11.0M'),
              ],
            ),
          ),

          const SizedBox(height: 10),

          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _ChartDay('Mon'),
              _ChartDay('Tue'),
              _ChartDay('Wed'),
              _ChartDay('Thu'),
              _ChartDay('Fri'),
              _ChartDay('Sat'),
              _ChartDay('Sun'),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // RECENT ACTIVITY
  // ============================================================

  Widget _buildRecentActivity() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.30),
        ),
      ),
      child: const Column(
        children: [
          _ActivityItem(
            icon: Icons.shopping_bag_rounded,
            iconColor: AppColors.primary,
            title: 'New Transaction #1204',
            subtitle: '2x ASUS ROG Strix G16 sold',
            time: '5 min ago',
          ),

          _ActivityItem(
            icon: Icons.build_circle_rounded,
            iconColor: AppColors.secondary,
            title: 'Service Completed',
            subtitle: 'Laptop ASUS - Customer: Budi S.',
            time: '32 min ago',
          ),

          _ActivityItem(
            icon: Icons.inventory_2_rounded,
            iconColor: AppColors.warning,
            title: 'Stock Updated',
            subtitle: 'MacBook Pro M2 arrived',
            time: '1 hr ago',
          ),
        ],
      ),
    );
  }

  // ============================================================
  // LOW STOCK PRODUCTS
  // ============================================================

  Widget _buildLowStockProducts() {
    return SizedBox(
      height: 155,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: const [
          _LowStockCard(
            name: 'ASUS ROG Strix G16',
            stock: '2 Left',
            icon: Icons.laptop_mac_rounded,
          ),

          SizedBox(width: 12),

          _LowStockCard(
            name: 'Lenovo ThinkPad X1',
            stock: '3 Left',
            icon: Icons.laptop_mac_rounded,
          ),

          SizedBox(width: 12),

          _LowStockCard(
            name: 'MacBook Pro M2',
            stock: '1 Left',
            icon: Icons.laptop_mac_rounded,
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// SUMMARY CARD
// ============================================================================

class _SummaryCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color iconColor;

  const _SummaryCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.30),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.035),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: iconColor, size: 25),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textSecondary,
                    letterSpacing: 0.8,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: AppColors.deepBlue,
                    letterSpacing: -0.8,
                  ),
                ),
              ],
            ),
          ),

          const Icon(Icons.chevron_right_rounded, color: AppColors.outline),
        ],
      ),
    );
  }
}

// ============================================================================
// PROFIT CARD
// ============================================================================

class _ProfitCard extends StatelessWidget {
  const _ProfitCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.deepBlue,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepBlue.withValues(alpha: 0.18),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'LABA BERSIH',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: Colors.white70,
                    letterSpacing: 0.8,
                  ),
                ),
              ),

              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.trending_up_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          const Text(
            'Rp 45.000.000',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.8,
            ),
          ),

          const SizedBox(height: 18),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: const LinearProgressIndicator(
              value: 0.75,
              minHeight: 7,
              backgroundColor: Color.fromARGB(79, 110, 94, 94),
              valueColor: AlwaysStoppedAnimation<Color>(
                AppColors.secondaryFixed,
              ),
            ),
          ),

          const SizedBox(height: 8),

          const Row(
            children: [
              Expanded(
                child: Text(
                  '75% to Monthly Goal',
                  style: TextStyle(fontSize: 11, color: Colors.white70),
                ),
              ),

              Text(
                'Rp 60M',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// REVENUE BAR
// ============================================================================

class _RevenueBar extends StatelessWidget {
  final String day;
  final double value;
  final String amount;
  final bool highlighted;

  const _RevenueBar({
    required this.day,
    required this.value,
    required this.amount,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              amount,
              style: TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.w700,
                color: highlighted
                    ? AppColors.primary
                    : AppColors.textSecondary,
              ),
            ),

            const SizedBox(height: 5),

            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              height: 135 * value,
              decoration: BoxDecoration(
                color: highlighted
                    ? AppColors.primary
                    : AppColors.primary.withValues(alpha: 0.18),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(7),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// CHART DAY
// ============================================================================

class _ChartDay extends StatelessWidget {
  final String text;

  const _ChartDay(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 10,
        color: AppColors.textSecondary,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

// ============================================================================
// ACTIVITY ITEM
// ============================================================================

class _ActivityItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String time;

  const _ActivityItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: iconColor, size: 21),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: AppColors.deepBlue,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          Text(
            time,
            style: const TextStyle(fontSize: 9, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// LOW STOCK CARD
// ============================================================================

class _LowStockCard extends StatelessWidget {
  final String name;
  final String stock;
  final IconData icon;

  const _LowStockCard({
    required this.name,
    required this.stock,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 190,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 62,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: AppColors.primary, size: 34),
          ),

          const SizedBox(height: 10),

          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: AppColors.deepBlue,
            ),
          ),

          const SizedBox(height: 5),

          Row(
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  color: AppColors.error,
                  shape: BoxShape.circle,
                ),
              ),

              const SizedBox(width: 5),

              Text(
                stock,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: AppColors.error,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
