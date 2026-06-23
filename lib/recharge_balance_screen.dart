import 'dart:ui';

import 'package:flutter/material.dart';

class RechargeBalanceScreen extends StatefulWidget {
  const RechargeBalanceScreen({super.key});

  @override
  State<RechargeBalanceScreen> createState() => _RechargeBalanceScreenState();
}

class _RechargeBalanceScreenState extends State<RechargeBalanceScreen> {
  String _selectedCurrency = 'USDT';
  final _amountController = TextEditingController(text: '0.00');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          SizedBox.expand(
            child: CustomPaint(
              painter: _GridPainter(),
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildAppBar(context),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'SELECT_CURRENCY',
                          style: TextStyle(
                            fontSize: 10,
                            color: Color(0xFF888888),
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        _buildCurrencyGrid(),
                        const SizedBox(height: 24),
                        const Text(
                          'INPUT_AMOUNT',
                          style: TextStyle(
                            fontSize: 10,
                            color: Color(0xFF888888),
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        _buildAmountInput(),
                        const SizedBox(height: 8),
                        _buildPresetAmounts(),
                        const SizedBox(height: 24),
                        _buildLogs(),
                      ],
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

  Widget _buildAppBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFFCCFF00)),
            onPressed: () => Navigator.of(context).pop(),
          ),
          const Expanded(
            child: Text(
              'RECHARGE_BALANCE',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(width: 48), // Для выравнивания
        ],
      ),
    );
  }

  Widget _buildCurrencyGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      childAspectRatio: 2.5,
      children: [
        _buildCurrencyButton('USDT', 'TRC20', Icons.money, _selectedCurrency == 'USDT'),
        _buildCurrencyButton('TON', 'TON', Icons.diamond, _selectedCurrency == 'TON'),
        _buildCurrencyButton('BTC', 'BITCOIN', Icons.currency_bitcoin, _selectedCurrency == 'BTC'),
        _buildCurrencyButton('ETH', 'ETHEREUM', Icons.monetization_on, _selectedCurrency == 'ETH'),
      ],
    );
  }

  Widget _buildCurrencyButton(
      String currency, String network, IconData icon, bool isActive) {
    return InkWell(
      onTap: () {
        setState(() {
          _selectedCurrency = currency;
        });
      },
      borderRadius: BorderRadius.circular(4),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: isActive ? const Color(0xFFCCFF00) : Colors.white10,
          ),
          color: isActive
              ? const Color(0xFFCCFF00).withOpacity(0.1)
              : Colors.white10.withOpacity(0.05),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isActive ? const Color(0xFFCCFF00) : Colors.white, size: 20),
            const SizedBox(width: 8),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currency,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isActive ? const Color(0xFFCCFF00) : Colors.white,
                  ),
                ),
                Text(
                  network,
                  style: const TextStyle(fontSize: 10, color: Color(0xFF888888)),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildAmountInput() {
    return TextField(
      controller: _amountController,
      keyboardType: TextInputType.number,
      textAlign: TextAlign.center,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Colors.white10),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Colors.white10),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Color(0xFFCCFF00)),
        ),
        prefixIcon: const Icon(Icons.attach_money, color: Color(0xFFCCFF00)),
        suffixIcon: Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              backgroundColor: const Color(0xFFCCFF00),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: const Text('TOP UP', style: TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }

  Widget _buildPresetAmounts() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [5, 10, 50, 100].map((amount) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: OutlinedButton(
              onPressed: () {
                _amountController.text = amount.toStringAsFixed(2);
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.white10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: Text(
                '\$$amount',
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildLogs() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.5),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            '[init] Enter amount to generate deposit address',
            style: TextStyle(fontSize: 10, color: Color(0xFF888888)),
          ),
          SizedBox(height: 4),
          Text(
            '[init] Minimum deposit: 10.00',
            style: TextStyle(fontSize: 10, color: Color(0xFF888888)),
          ),
          SizedBox(height: 4),
          Text(
            '[init] Network confirmation required: 1',
            style: TextStyle(fontSize: 10, color: Color(0xFF888888)),
          ),
        ],
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFCCFF00).withOpacity(0.05)
      ..strokeWidth = 0.5;

    const double step = 20;

    for (double i = 0; i < size.width; i += step) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }

    for (double i = 0; i < size.height; i += step) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
