import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'recharge_balance_screen.dart';

void main() {
  runApp(const ThreeWgApp());
}

class ThreeWgApp extends StatelessWidget {
  const ThreeWgApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '3WG Mobile',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF000000),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
        ),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFCCFF00),
          secondary: Color(0xFFFF9900),
          surface: Color(0xFF1A1A1A),
        ),
        textTheme: GoogleFonts.jetBrainsMonoTextTheme(
          ThemeData.dark().textTheme,
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

enum DashboardTab { home, configs, security, settings }

class _DashboardScreenState extends State<DashboardScreen> {
  DashboardTab _activeTab = DashboardTab.home;
  String _activeNodeId = 'NL';

  final List<_Node> _nodes = const [
    _Node(id: 'NL', code: 'NL', name: 'AMSTERDAM', signal: 4, pingMs: 24),
    _Node(id: 'DE', code: 'DE', name: 'FRANKFURT', signal: 5, pingMs: 18),
    _Node(id: 'FI', code: 'FI', name: 'HELSINKI', signal: 3, pingMs: 32),
    _Node(id: 'US', code: 'US', name: 'NEW YORK', signal: 2, pingMs: 85),
    _Node(id: 'TR', code: 'TR', name: 'ISTANBUL', signal: 4, pingMs: 45),
  ];

  final int _subscriptionProgress = 50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: Center(
        child: SizedBox(
          width: 430, // имитация ширины мобильного экрана
          child: SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildBalanceCard(),
                        const SizedBox(height: 16),
                        _buildSubscriptionCard(),
                        const SizedBox(height: 16),
                        _buildNodesCard(),
                        const SizedBox(height: 16),
                        _buildQuickActions(),
                        const SizedBox(height: 16),
                        _buildStatsRow(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Colors.black,
        border: Border(
          bottom: BorderSide(color: Colors.white24, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFCCFF00).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: const Color(0xFFCCFF00).withOpacity(0.4),
                  ),
                ),
                child: const Icon(Icons.person, color: Color(0xFFCCFF00)),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'USER_ID',
                    style: TextStyle(
                      fontSize: 10,
                      color: Color(0xFF888888),
                      letterSpacing: 1.5,
                    ),
                  ),
                  Text(
                    '774129',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFFCCFF00),
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFCCFF00).withOpacity(0.05),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: const Color(0xFFCCFF00).withOpacity(0.3),
              ),
            ),
            child: Row(
              children: const [
                Padding(
                  padding: EdgeInsets.only(right: 6),
                  child: CircleAvatar(
                    radius: 4,
                    backgroundColor: Color(0xFFCCFF00),
                  ),
                ),
                Text(
                  '[ PROTECTED ]',
                  style: TextStyle(
                    fontSize: 10,
                    color: Color(0xFFCCFF00),
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceCard() {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white10),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF1A1A1A), Color(0xFF000000)],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'BALANCE',
                      style: TextStyle(
                        fontSize: 10,
                        color: Color(0xFF888888),
                        letterSpacing: 1.5,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '15.50 USDT',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      '≈ \$15.50 USD',
                      style: TextStyle(
                        fontSize: 10,
                        color: Color(0xFF888888),
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 52,
                child: TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: const Color(0xFFCCFF00),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(8),
                        bottomRight: Radius.circular(8),
                      ),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const RechargeBalanceScreen()),
                    );
                  },
                  child: const Text(
                    'DEPOSIT',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          right: 0,
          top: 0,
          bottom: 52, // чтобы не залезать на кнопку
          child: Opacity(
            opacity: 0.12,
            child: Container(
              width: 120,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0x22CCFF00),
                    Colors.transparent,
                  ],
                ),
              ),
              foregroundDecoration: const BoxDecoration(
                border: Border(
                  left: BorderSide(color: Color(0x33CCFF00), width: 1),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubscriptionCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFF9900).withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFF9900).withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: const [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PROTOCOL',
                      style: TextStyle(
                        fontSize: 10,
                        color: Color(0xFF888888),
                        letterSpacing: 1.5,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'AMNEZIA_WG',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFF9900),
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.shield, color: Color(0xFFFF9900)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'REMAINING',
                style: TextStyle(
                  fontSize: 10,
                  color: Color(0xFF888888),
                  letterSpacing: 1.5,
                ),
              ),
              Text(
                '14 DAYS',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFFF9900),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: SizedBox(
              height: 6,
              child: LinearProgressIndicator(
                value: _subscriptionProgress / 100,
                backgroundColor: Colors.white10,
                valueColor:
                    const AlwaysStoppedAnimation<Color>(Color(0xFFFF9900)),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Divider(color: Colors.white10, height: 1),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'EXPIRES',
                style: TextStyle(
                  fontSize: 10,
                  color: Color(0xFF888888),
                  letterSpacing: 1.5,
                ),
              ),
              Text(
                '2025-02-08',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF888888),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNodesCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'NODE_MANAGEMENT',
          style: TextStyle(
            fontSize: 10,
            color: Color(0xFF888888),
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 8),
        Column(
          children: _nodes
              .map(
                (node) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _buildNodeTile(node),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildNodeTile(_Node node) {
    final isActive = node.id == _activeNodeId;

    return InkWell(
      onTap: () {
        setState(() {
          _activeNodeId = node.id;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive ? const Color(0xFFCCFF00) : Colors.white10,
          ),
          color: isActive
              ? const Color(0xFFCCFF00).withOpacity(0.08)
              : Colors.white10.withOpacity(0.03),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isActive ? const Color(0xFFCCFF00) : Colors.white10,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                node.code,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isActive ? Colors.black : Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    node.name,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'PING: ${node.pingMs}ms',
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF888888),
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            _SignalStrength(level: node.signal),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: isActive ? const Color(0xFFCCFF00) : Colors.white10,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                isActive ? 'ACTIVE' : 'CONNECT',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  color: isActive ? Colors.black : const Color(0xFF888888),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(
          child: _QuickActionCard(
            icon: Icons.vpn_key,
            title: 'MY_KEYS',
            subtitle: 'Manage access',
            onTap: () {},
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _QuickActionCard(
            icon: Icons.speed,
            title: 'SPEED_TEST',
            subtitle: 'Check latency',
            onTap: () {},
          ),
        ),
      ],
    );
  }

  Widget _buildStatsRow() {
    const stats = [
      _Stat(label: 'UPTIME', value: '14d 6h'),
      _Stat(label: 'DATA', value: '124 GB'),
      _Stat(label: 'SESSIONS', value: '847'),
    ];

    return Row(
      children: stats
          .map(
            (s) => Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.white10),
                  color: Colors.white10.withOpacity(0.03),
                ),
                child: Column(
                  children: [
                    Text(
                      s.value,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFCCFF00),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      s.label,
                      style: const TextStyle(
                        fontSize: 9,
                        color: Color(0xFF888888),
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.black,
        border: Border(
          top: BorderSide(color: Colors.white24, width: 0.5),
        ),
      ),
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: DashboardTab.values.map((tab) {
          final isActive = tab == _activeTab;

          String label;
          IconData icon;
          switch (tab) {
            case DashboardTab.home:
              label = 'HOME';
              icon = Icons.home_filled;
              break;
            case DashboardTab.configs:
              label = 'CONFIGS';
              icon = Icons.vpn_key;
              break;
            case DashboardTab.security:
              label = 'SECURITY';
              icon = Icons.shield;
              break;
            case DashboardTab.settings:
              label = 'SETTINGS';
              icon = Icons.settings;
              break;
          }

          return Expanded(
            child: InkWell(
              onTap: () {
                setState(() {
                  _activeTab = tab;
                });
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      icon,
                      size: 20,
                      color: isActive
                          ? const Color(0xFFCCFF00)
                          : const Color(0xFF888888),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                        color: isActive
                            ? const Color(0xFFCCFF00)
                            : const Color(0xFF888888),
                      ),
                    ),
                    const SizedBox(height: 2),
                    if (isActive)
                      Container(
                        width: 32,
                        height: 2,
                        decoration: BoxDecoration(
                          color: const Color(0xFFCCFF00),
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _Node {
  final String id;
  final String code;
  final String name;
  final int signal;
  final int pingMs;

  const _Node({
    required this.id,
    required this.code,
    required this.name,
    required this.signal,
    required this.pingMs,
  });
}

class _SignalStrength extends StatelessWidget {
  final int level;

  const _SignalStrength({required this.level});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(5, (i) {
        final bar = i + 1;
        final active = bar <= level;
        return Container(
          width: 3,
          height: 6.0 + bar * 2,
          margin: const EdgeInsets.symmetric(horizontal: 1),
          decoration: BoxDecoration(
            color: active ? const Color(0xFFCCFF00) : Colors.white24,
            borderRadius: BorderRadius.circular(2),
          ),
        );
      }),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white10),
          color: Colors.white10.withOpacity(0.03),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: const Color(0xFFCCFF00), size: 20),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 10,
                color: Color(0xFF888888),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat {
  final String label;
  final String value;

  const _Stat({required this.label, required this.value});
}
