import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../app/theme/app_colors.dart';

class PosPage extends StatefulWidget {
  const PosPage({super.key});

  @override
  State<PosPage> createState() => _PosPageState();
}

class _PosPageState extends State<PosPage> {
  // ============================================================
  // CONTROLLERS
  // ============================================================

  final TextEditingController _skuController = TextEditingController();

  final TextEditingController _discountController = TextEditingController(
    text: '0',
  );

  final TextEditingController _paymentController = TextEditingController(
    text: '0',
  );

  // ============================================================
  // DATA KERANJANG
  // ============================================================

  final List<_CartItem> _cartItems = [];

  // ============================================================
  // DATA PRODUK SEMENTARA
  // NANTI DIGANTI API / DATABASE
  // ============================================================

  final Map<String, _Product> _products = const {
    'ASUS-ROG-G16': _Product(
      sku: 'ASUS-ROG-G16',
      name: 'ASUS ROG Strix G16',
      price: 18500000,
      stock: 5,
    ),
    'LENOVO-X1': _Product(
      sku: 'LENOVO-X1',
      name: 'Lenovo ThinkPad X1',
      price: 14500000,
      stock: 3,
    ),
    'MACBOOK-M2': _Product(
      sku: 'MACBOOK-M2',
      name: 'MacBook Pro M2',
      price: 22000000,
      stock: 4,
    ),
    'MOUSE-LOGITECH': _Product(
      sku: 'MOUSE-LOGITECH',
      name: 'Logitech Wireless Mouse',
      price: 450000,
      stock: 20,
    ),
    'KEYBOARD-MECH': _Product(
      sku: 'KEYBOARD-MECH',
      name: 'Mechanical Keyboard',
      price: 850000,
      stock: 12,
    ),
  };

  // ============================================================
  // DISPOSE
  // ============================================================

  @override
  void dispose() {
    _skuController.dispose();
    _discountController.dispose();
    _paymentController.dispose();
    super.dispose();
  }

  // ============================================================
  // FORMAT RUPIAH
  // ============================================================

  String _formatRupiah(double value) {
    final int number = value.round();
    final String text = number.toString();

    final StringBuffer result = StringBuffer();

    for (int i = 0; i < text.length; i++) {
      if (i > 0 && (text.length - i) % 3 == 0) {
        result.write('.');
      }

      result.write(text[i]);
    }

    return 'Rp ${result.toString()}';
  }

  // ============================================================
  // PARSE ANGKA
  // ============================================================

  double _parseNumber(String value) {
    return double.tryParse(value.replaceAll('.', '').replaceAll(',', '')) ?? 0;
  }

  // ============================================================
  // TAMBAH PRODUK BERDASARKAN SKU / BARCODE
  // ============================================================

  void _addProductBySku() {
    final String sku = _skuController.text.trim().toUpperCase();

    if (sku.isEmpty) {
      _showMessage(
        'Masukkan SKU / ID / barcode barang terlebih dahulu.',
        error: true,
      );
      return;
    }

    final _Product? product = _products[sku];

    if (product == null) {
      _showMessage('Produk "$sku" tidak ditemukan.', error: true);
      return;
    }

    final int existingIndex = _cartItems.indexWhere(
      (item) => item.product.sku == product.sku,
    );

    if (existingIndex >= 0) {
      final _CartItem item = _cartItems[existingIndex];

      if (item.quantity >= product.stock) {
        _showMessage(
          'Stok ${product.name} hanya ${product.stock} unit.',
          error: true,
        );
        return;
      }

      setState(() {
        item.quantity++;
        _skuController.clear();
      });

      _showMessage('${product.name} ditambahkan lagi.');
    } else {
      setState(() {
        _cartItems.add(_CartItem(product: product, quantity: 1));

        _skuController.clear();
      });

      _showMessage('${product.name} ditambahkan ke keranjang.');
    }
  }

  // ============================================================
  // SCAN BARCODE
  // ============================================================

  void _scanBarcode() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return _BarcodeScannerPage(
            onBarcodeDetected: (String barcode) {
              Navigator.pop(context);

              _skuController.text = barcode;

              _addProductBySku();
            },
          );
        },
      ),
    );
  }

  // ============================================================
  // TAMBAH QTY
  // ============================================================

  void _increaseQuantity(int index) {
    final _CartItem item = _cartItems[index];

    if (item.quantity >= item.product.stock) {
      _showMessage(
        'Stok ${item.product.name} hanya ${item.product.stock} unit.',
        error: true,
      );
      return;
    }

    setState(() {
      item.quantity++;
    });
  }

  // ============================================================
  // KURANG QTY
  // ============================================================

  void _decreaseQuantity(int index) {
    final _CartItem item = _cartItems[index];

    setState(() {
      if (item.quantity > 1) {
        item.quantity--;
      } else {
        _cartItems.removeAt(index);
      }
    });
  }

  // ============================================================
  // HAPUS ITEM
  // ============================================================

  void _removeItem(int index) {
    final String name = _cartItems[index].product.name;

    setState(() {
      _cartItems.removeAt(index);
    });

    _showMessage('$name dihapus dari keranjang.');
  }

  // ============================================================
  // SUBTOTAL
  // ============================================================

  double get _subtotal {
    double total = 0;

    for (final _CartItem item in _cartItems) {
      total += item.product.price * item.quantity;
    }

    return total;
  }

  // ============================================================
  // DISKON
  // ============================================================

  double get _discount {
    final double discount = _parseNumber(_discountController.text);

    if (discount < 0) {
      return 0;
    }

    if (discount > _subtotal) {
      return _subtotal;
    }

    return discount;
  }

  // ============================================================
  // TOTAL
  // ============================================================

  double get _total {
    final double result = _subtotal - _discount;

    return result < 0 ? 0 : result;
  }

  // ============================================================
  // PEMBAYARAN
  // ============================================================

  double get _payment {
    return _parseNumber(_paymentController.text);
  }

  // ============================================================
  // KEMBALIAN
  // ============================================================

  double get _change {
    final double result = _payment - _total;

    return result < 0 ? 0 : result;
  }

  // ============================================================
  // PROSES PEMBAYARAN
  // ============================================================

  void _processPayment() {
    if (_cartItems.isEmpty) {
      _showMessage('Keranjang masih kosong.', error: true);
      return;
    }

    if (_payment < _total) {
      _showMessage(
        'Pembayaran kurang ${_formatRupiah(_total - _payment)}.',
        error: true,
      );
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Row(
            children: [
              Icon(Icons.check_circle_rounded, color: Color(0xFF22C55E)),
              SizedBox(width: 10),
              Expanded(child: Text('Transaksi Berhasil')),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _PaymentSummaryRow(
                label: 'Jumlah Barang',
                value: '$_totalQuantity unit',
              ),
              const SizedBox(height: 8),
              _PaymentSummaryRow(
                label: 'Subtotal',
                value: _formatRupiah(_subtotal),
              ),
              const SizedBox(height: 8),
              _PaymentSummaryRow(
                label: 'Diskon',
                value: _formatRupiah(_discount),
              ),
              const Divider(height: 24),
              _PaymentSummaryRow(
                label: 'TOTAL',
                value: _formatRupiah(_total),
                bold: true,
              ),
              const SizedBox(height: 8),
              _PaymentSummaryRow(
                label: 'Bayar',
                value: _formatRupiah(_payment),
              ),
              const SizedBox(height: 8),
              _PaymentSummaryRow(
                label: 'Kembalian',
                value: _formatRupiah(_change),
                bold: true,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Tutup'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                setState(() {
                  _cartItems.clear();
                  _discountController.text = '0';
                  _paymentController.text = '0';
                  _skuController.clear();
                });

                _showMessage('Transaksi baru siap digunakan.');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Transaksi Baru'),
            ),
          ],
        );
      },
    );
  }

  // ============================================================
  // PESAN
  // ============================================================

  void _showMessage(String message, {bool error = false}) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: error ? AppColors.error : AppColors.primary,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // =====================================================
            // HEADER
            // =====================================================
            _buildHeader(),

            // =====================================================
            // CONTENT
            // =====================================================
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildPageTitle(),

                    const SizedBox(height: 20),

                    _buildProductInput(),

                    const SizedBox(height: 20),

                    _buildCart(),

                    const SizedBox(height: 20),

                    _buildPaymentSection(),
                  ],
                ),
              ),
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
      width: double.infinity,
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
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary.withValues(alpha: 0.10),
            ),
            child: const Icon(
              Icons.point_of_sale_rounded,
              color: AppColors.primary,
              size: 25,
            ),
          ),

          const SizedBox(width: 12),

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
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Point of Sale',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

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
            child: const Icon(
              Icons.receipt_long_rounded,
              color: AppColors.deepBlue,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PAGE TITLE
  // ============================================================

  Widget _buildPageTitle() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Point of Sale',
          style: TextStyle(
            fontSize: 27,
            fontWeight: FontWeight.w800,
            color: AppColors.deepBlue,
          ),
        ),
        SizedBox(height: 5),
        Text(
          'Buat transaksi penjualan dengan cepat.',
          style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  // ============================================================
  // PRODUCT INPUT
  // ============================================================

  Widget _buildProductInput() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.90),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tambah Barang',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.deepBlue,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'Scan barcode atau masukkan SKU / ID barang.',
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),

          const SizedBox(height: 16),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: _skuController,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) {
                    _addProductBySku();
                  },
                  decoration: InputDecoration(
                    hintText: 'SKU / Barcode / ID Barang',
                    prefixIcon: const Icon(Icons.qr_code_2_rounded),
                    filled: true,
                    fillColor: AppColors.background,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(13),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 15,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 8),

              SizedBox(
                width: 52,
                height: 52,
                child: ElevatedButton(
                  onPressed: _scanBarcode,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.deepBlue,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                  child: const Icon(Icons.qr_code_scanner_rounded),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: _addProductBySku,
              icon: const Icon(Icons.add_shopping_cart_rounded),
              label: const Text(
                'Tambah ke Keranjang',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
            ),
          ),

          const SizedBox(height: 14),

          const Text(
            'Contoh SKU',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 8),

          _buildSampleSku(),
        ],
      ),
    );
  }

  // ============================================================
  // SAMPLE SKU
  // ============================================================

  Widget _buildSampleSku() {
    return Wrap(
      spacing: 7,
      runSpacing: 7,
      children: [
        _SkuChip(
          text: 'ASUS-ROG-G16',
          onTap: () {
            _skuController.text = 'ASUS-ROG-G16';
            _addProductBySku();
          },
        ),
        _SkuChip(
          text: 'LENOVO-X1',
          onTap: () {
            _skuController.text = 'LENOVO-X1';
            _addProductBySku();
          },
        ),
        _SkuChip(
          text: 'MACBOOK-M2',
          onTap: () {
            _skuController.text = 'MACBOOK-M2';
            _addProductBySku();
          },
        ),
        _SkuChip(
          text: 'MOUSE-LOGITECH',
          onTap: () {
            _skuController.text = 'MOUSE-LOGITECH';
            _addProductBySku();
          },
        ),
      ],
    );
  }

  // ============================================================
  // CART
  // ============================================================

  Widget _buildCart() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.90),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Keranjang',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.deepBlue,
                  ),
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${_cartItems.length} Item',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          if (_cartItems.isEmpty)
            _buildEmptyCart()
          else
            Column(
              children: [
                for (int index = 0; index < _cartItems.length; index++)
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: index == _cartItems.length - 1 ? 0 : 10,
                    ),
                    child: _buildCartItem(_cartItems[index], index),
                  ),
              ],
            ),

          if (_cartItems.isNotEmpty) ...[
            const SizedBox(height: 18),
            const Divider(),
            const SizedBox(height: 14),
            _buildSubtotalRow(),
          ],
        ],
      ),
    );
  }

  // ============================================================
  // EMPTY CART
  // ============================================================

  Widget _buildEmptyCart() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 35),
      child: const Column(
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 50,
            color: AppColors.outline,
          ),
          SizedBox(height: 12),
          Text(
            'Keranjang masih kosong',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 5),
          Text(
            'Scan barcode atau masukkan SKU barang.',
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // CART ITEM
  // ============================================================

  Widget _buildCartItem(_CartItem item, int index) {
    final double subtotal = item.product.price * item.quantity;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.20),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.laptop_mac_rounded,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(width: 11),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: AppColors.deepBlue,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      item.product.sku,
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.textSecondary,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      _formatRupiah(item.product.price),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              IconButton(
                onPressed: () {
                  _removeItem(index);
                },
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  color: AppColors.error,
                  size: 21,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              const Text(
                'Qty',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(width: 10),

              Container(
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.outlineVariant.withValues(alpha: 0.35),
                  ),
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        _decreaseQuantity(index);
                      },
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 35),
                      icon: const Icon(Icons.remove_rounded, size: 17),
                    ),

                    SizedBox(
                      width: 28,
                      child: Text(
                        '${item.quantity}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        _increaseQuantity(index);
                      },
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 35),
                      icon: const Icon(Icons.add_rounded, size: 17),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'Subtotal',
                    style: TextStyle(
                      fontSize: 9,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    _formatRupiah(subtotal),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: AppColors.deepBlue,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SUBTOTAL
  // ============================================================

  Widget _buildSubtotalRow() {
    return Column(
      children: [
        _PaymentSummaryRow(label: 'Subtotal', value: _formatRupiah(_subtotal)),
        const SizedBox(height: 8),
        _PaymentSummaryRow(
          label: 'Jumlah Barang',
          value: '$_totalQuantity unit',
        ),
      ],
    );
  }

  // ============================================================
  // TOTAL QTY
  // ============================================================

  int get _totalQuantity {
    int quantity = 0;

    for (final _CartItem item in _cartItems) {
      quantity += item.quantity;
    }

    return quantity;
  }

  // ============================================================
  // PAYMENT SECTION
  // ============================================================

  Widget _buildPaymentSection() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.deepBlue,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepBlue.withValues(alpha: 0.18),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pembayaran',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 18),

          _PaymentSummaryRow(
            label: 'Subtotal',
            value: _formatRupiah(_subtotal),
            white: true,
          ),

          const SizedBox(height: 8),

          _PaymentSummaryRow(
            label: 'Diskon',
            value: _formatRupiah(_discount),
            white: true,
          ),

          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(color: Colors.white24),
          ),

          const Text(
            'TOTAL',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: Colors.white70,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            _formatRupiah(_total),
            style: const TextStyle(
              fontSize: 29,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 18),

          // ======================================================
          // DISKON
          // ======================================================
          TextField(
            controller: _discountController,
            keyboardType: TextInputType.number,
            onChanged: (_) {
              setState(() {});
            },
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
            decoration: InputDecoration(
              labelText: 'Diskon',
              labelStyle: const TextStyle(color: Colors.white70),
              prefixText: 'Rp ',
              prefixStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
              filled: true,
              fillColor: Colors.white.withValues(alpha: 0.08),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(13),
                borderSide: const BorderSide(color: Colors.white24),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(13),
                borderSide: const BorderSide(color: Colors.white),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // ======================================================
          // PEMBAYARAN
          // ======================================================
          TextField(
            controller: _paymentController,
            keyboardType: TextInputType.number,
            onChanged: (_) {
              setState(() {});
            },
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
            decoration: InputDecoration(
              labelText: 'Uang Dibayar',
              labelStyle: const TextStyle(color: Colors.white70),
              prefixText: 'Rp ',
              prefixStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
              filled: true,
              fillColor: Colors.white.withValues(alpha: 0.08),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(13),
                borderSide: const BorderSide(color: Colors.white24),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(13),
                borderSide: const BorderSide(color: Colors.white),
              ),
            ),
          ),

          const SizedBox(height: 14),

          // ======================================================
          // KEMBALIAN
          // ======================================================
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Kembalian',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                ),
                Text(
                  _formatRupiah(_change),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // ======================================================
          // PAYMENT BUTTON
          // ======================================================
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: _processPayment,
              icon: const Icon(Icons.payment_rounded),
              label: const Text(
                'Proses Pembayaran',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.secondary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// PRODUCT MODEL
// ============================================================

class _Product {
  final String sku;
  final String name;
  final double price;
  final int stock;

  const _Product({
    required this.sku,
    required this.name,
    required this.price,
    required this.stock,
  });
}

// ============================================================
// CART MODEL
// ============================================================

class _CartItem {
  final _Product product;
  int quantity;

  _CartItem({required this.product, required this.quantity});
}

// ============================================================
// SKU CHIP
// ============================================================

class _SkuChip extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const _SkuChip({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}

// ============================================================
// PAYMENT SUMMARY ROW
// ============================================================

class _PaymentSummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  final bool white;

  const _PaymentSummaryRow({
    required this.label,
    required this.value,
    this.bold = false,
    this.white = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
              color: white ? Colors.white70 : AppColors.textSecondary,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: bold ? 14 : 12,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
            color: white ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

// ============================================================
// BARCODE SCANNER PAGE
// ============================================================

class _BarcodeScannerPage extends StatefulWidget {
  final Function(String barcode) onBarcodeDetected;

  const _BarcodeScannerPage({required this.onBarcodeDetected});

  @override
  State<_BarcodeScannerPage> createState() => _BarcodeScannerPageState();
}

class _BarcodeScannerPageState extends State<_BarcodeScannerPage> {
  final MobileScannerController _scannerController = MobileScannerController();

  bool _isDetected = false;

  @override
  void dispose() {
    _scannerController.dispose();
    super.dispose();
  }

  // ============================================================
  // BARCODE DETECTED
  // ============================================================

  void _handleBarcode(BarcodeCapture capture) {
    if (_isDetected) {
      return;
    }

    for (final Barcode barcode in capture.barcodes) {
      final String? value = barcode.rawValue;

      if (value != null && value.trim().isNotEmpty) {
        _isDetected = true;

        _scannerController.stop();

        widget.onBarcodeDetected(value.trim());

        break;
      }
    }
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text(
          'Scan Barcode',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            onPressed: () {
              _scannerController.toggleTorch();
            },
            icon: const Icon(Icons.flash_on_rounded),
          ),
          IconButton(
            onPressed: () {
              _scannerController.switchCamera();
            },
            icon: const Icon(Icons.cameraswitch_rounded),
          ),
        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ======================================================
          // CAMERA
          // ======================================================
          MobileScanner(
            controller: _scannerController,
            onDetect: _handleBarcode,
          ),

          // ======================================================
          // DARK OVERLAY
          // ======================================================
          Container(color: Colors.black.withValues(alpha: 0.35)),

          // ======================================================
          // SCANNER FRAME
          // ======================================================
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 290,
                  height: 190,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 3),
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),

                const SizedBox(height: 24),

                const Text(
                  'Arahkan barcode ke dalam kotak',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Barcode akan dibaca secara otomatis',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),

          // ======================================================
          // BOTTOM BUTTON
          // ======================================================
          Positioned(
            bottom: 35,
            left: 24,
            right: 24,
            child: SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.close_rounded),
                label: const Text(
                  'Batal',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
