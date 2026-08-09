import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';

class InventoryPage extends StatelessWidget {
  const InventoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ============================================================
              // HEADER
              // ============================================================
              _buildHeader(),

              const SizedBox(height: 24),

              // ============================================================
              // PAGE TITLE
              // ============================================================
              const Text(
                'Inventory Management',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Audit, transfer, and health analysis',
                style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
              ),

              const SizedBox(height: 24),

              // ============================================================
              // INVENTORY HEALTH OVERVIEW
              // ============================================================
              _SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Inventory Health Overview',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),

                    const SizedBox(height: 16),

                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.45,
                      children: const [
                        _HealthCard(
                          title: 'Total SKUs',
                          value: '1,420',
                          color: AppColors.primary,
                        ),
                        _HealthCard(
                          title: 'Fast Moving',
                          value: '385',
                          color: Color(0xFF22C55E),
                        ),
                        _HealthCard(
                          title: 'Dead Stock (60d+)',
                          value: '42',
                          color: Color(0xFFEF4444),
                        ),
                        _HealthCard(
                          title: 'Low Stock',
                          value: '18',
                          color: Color(0xFFF59E0B),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ============================================================
              // STOCK OPNAME
              // ============================================================
              _StockOpnameCard(),

              const SizedBox(height: 20),

              // ============================================================
              // WAREHOUSE TRANSFER
              // ============================================================
              _WarehouseTransferCard(),

              const SizedBox(height: 20),

              // ============================================================
              // ATTENTION REQUIRED
              // ============================================================
              _AttentionRequiredCard(),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 4),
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
          // ==========================================================
          // PROFILE ICON
          // ==========================================================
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

          // ==========================================================
          // BRAND
          // ==========================================================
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

          // ==========================================================
          // NOTIFICATION
          // ==========================================================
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
}

// ==========================================================================
// SECTION CARD
// ==========================================================================

class _SectionCard extends StatelessWidget {
  final Widget child;

  const _SectionCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFC4C5D9).withValues(alpha: 0.35),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}

// ==========================================================================
// HEALTH CARD
// ==========================================================================

class _HealthCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _HealthCard({
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF4FF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFC4C5D9).withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            value,
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================================================
// STOCK OPNAME
// ==========================================================================

class _StockOpnameCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ============================================================
          // HEADER
          // ============================================================
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Stock Opname',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),

              const Icon(
                Icons.qr_code_scanner_rounded,
                color: AppColors.primary,
                size: 27,
              ),
            ],
          ),

          const SizedBox(height: 10),

          const Text(
            'Scan QR/Barcode untuk memverifikasi stok fisik '
            'dengan stok sistem secara real-time.',
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 16),

          // ============================================================
          // SCANNER
          // ============================================================
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () {
              _showScannerMessage(context);
            },
            child: Container(
              width: double.infinity,
              height: 145,
              decoration: BoxDecoration(
                color: const Color(0xFFD3E4FE),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.45),
                  width: 2,
                ),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.document_scanner_outlined,
                    size: 42,
                    color: AppColors.primary,
                  ),

                  SizedBox(height: 10),

                  Text(
                    'Tap untuk Scan',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // ============================================================
          // PROGRESS HEADER
          // ============================================================
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Audit Progress (Electronics)',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),

              Text(
                '65%',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 7),

          // ============================================================
          // PROGRESS BAR
          // ============================================================
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: const LinearProgressIndicator(
              value: 0.65,
              minHeight: 8,
              backgroundColor: Color(0xFFD3E4FE),
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }

  void _showScannerMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Fitur scanner akan dihubungkan dengan kamera '
          'pada tahap berikutnya.',
        ),
      ),
    );
  }
}

// ==========================================================================
// WAREHOUSE TRANSFER
// ==========================================================================

class _WarehouseTransferCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ============================================================
          // HEADER
          // ============================================================
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Warehouse Transfer',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),

              TextButton(
                onPressed: () {
                  _showAllTransfers(context);
                },
                child: const Text('View All'),
              ),
            ],
          ),

          const Text(
            'Manage stock movement antara Gudang Pusat '
            'dan Toko Cabang.',
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 16),

          // ============================================================
          // TRANSFER 1
          // ============================================================
          const _TransferItem(
            code: 'TRF-2023-089',
            destination: 'Pusat → Cab. Sudirman',
            status: 'In Transit',
            statusColor: Color(0xFFF59E0B),
            icon: Icons.local_shipping_outlined,
          ),

          const SizedBox(height: 10),

          // ============================================================
          // TRANSFER 2
          // ============================================================
          const _TransferItem(
            code: 'TRF-2023-088',
            destination: 'Cab. Kemang → Pusat',
            status: 'Completed',
            statusColor: Color(0xFF22C55E),
            icon: Icons.check_circle_outline,
          ),

          const SizedBox(height: 16),

          // ============================================================
          // NEW TRANSFER BUTTON
          // ============================================================
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: () {
                _newTransfer(context);
              },
              icon: const Icon(Icons.add_rounded),
              label: const Text(
                'New Transfer',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAllTransfers(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Halaman seluruh transfer akan dibuat berikutnya.'),
      ),
    );
  }

  void _newTransfer(BuildContext context) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'New Warehouse Transfer',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Form transfer gudang akan tersedia pada '
                  'tahap implementasi berikutnya.',
                  style: TextStyle(color: AppColors.textSecondary),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ==========================================================================
// TRANSFER ITEM
// ==========================================================================

class _TransferItem extends StatelessWidget {
  final String code;
  final String destination;
  final String status;
  final Color statusColor;
  final IconData icon;

  const _TransferItem({
    required this.code,
    required this.destination,
    required this.status,
    required this.statusColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF4FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFC4C5D9).withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          // ==========================================================
          // ICON
          // ==========================================================
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: statusColor, size: 20),
          ),

          const SizedBox(width: 10),

          // ==========================================================
          // INFORMATION
          // ==========================================================
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  code,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  destination,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // ==========================================================
          // STATUS
          // ==========================================================
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              status,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: statusColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================================================
// ATTENTION REQUIRED
// ==========================================================================

class _AttentionRequiredCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Attention Required',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 20),

          // ============================================================
          // DEAD STOCK
          // ============================================================
          const Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                size: 18,
                color: Color(0xFFEF4444),
              ),

              SizedBox(width: 6),

              Text(
                'Dead Stock (60+ Days)',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFEF4444),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          const _ProductAttentionItem(
            name: 'Cooling Pad Pro X1',
            sku: 'SKU: CP-X1-BLK',
            quantity: '24 units',
            info: '85 Days',
            infoColor: Color(0xFFEF4444),
          ),

          const _ProductAttentionItem(
            name: 'Legacy Port Hub V2',
            sku: 'SKU: LH-V2-WHT',
            quantity: '18 units',
            info: '72 Days',
            infoColor: Color(0xFFEF4444),
          ),

          const SizedBox(height: 18),

          Container(
            height: 1,
            color: const Color(0xFFC4C5D9).withValues(alpha: 0.25),
          ),

          const SizedBox(height: 18),

          // ============================================================
          // FAST MOVING
          // ============================================================
          const Row(
            children: [
              Icon(
                Icons.trending_up_rounded,
                size: 18,
                color: Color(0xFF22C55E),
              ),

              SizedBox(width: 6),

              Text(
                'Fast Moving (Restock Soon)',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF22C55E),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          const _ProductAttentionItem(
            name: 'MechKeys Low Pro',
            sku: 'SKU: MK-LP-ALU',
            quantity: '5 units left',
            info: '~2 days supply',
            infoColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}

// ==========================================================================
// PRODUCT ATTENTION ITEM
// ==========================================================================

class _ProductAttentionItem extends StatelessWidget {
  final String name;
  final String sku;
  final String quantity;
  final String info;
  final Color infoColor;

  const _ProductAttentionItem({
    required this.name,
    required this.sku,
    required this.quantity,
    required this.info,
    required this.infoColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          // ==========================================================
          // PRODUCT ICON
          // ==========================================================
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: const Color(0xFFD3E4FE),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: const Color(0xFFC4C5D9).withValues(alpha: 0.2),
              ),
            ),
            child: const Icon(
              Icons.laptop_mac_rounded,
              color: AppColors.primary,
              size: 22,
            ),
          ),

          const SizedBox(width: 12),

          // ==========================================================
          // PRODUCT INFO
          // ==========================================================
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  sku,
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // ==========================================================
          // QUANTITY + INFO
          // ==========================================================
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                quantity,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                info,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: infoColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
