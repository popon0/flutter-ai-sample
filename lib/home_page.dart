import 'package:flutter/material.dart';
import 'about_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  static const List<_Transaction> _transactions = [
    _Transaction('Gojek', 'Transport', -45000, Icons.directions_bike, Color(0xFF00AA5B), '10:24'),
    _Transaction('GoPay Top Up', 'Top Up', 500000, Icons.account_balance_wallet, Color(0xFF1A56DB), '09:15'),
    _Transaction('Indomaret', 'Belanja', -87500, Icons.shopping_bag, Color(0xFFE74C3C), '08:50'),
    _Transaction('Transfer Masuk', 'Transfer', 2000000, Icons.swap_horiz, Color(0xFF27AE60), 'Kemarin'),
    _Transaction('Netflix', 'Langganan', -65000, Icons.play_circle, Color(0xFFE50914), 'Kemarin'),
    _Transaction('PLN', 'Tagihan', -350000, Icons.bolt, Color(0xFFF39C12), '19 Mei'),
    _Transaction('Gaji Bulanan', 'Pemasukan', 8500000, Icons.business_center, Color(0xFF2980B9), '18 Mei'),
  ];

  static const List<_SpendingCategory> _categories = [
    _SpendingCategory('Makanan & Minuman', 0.68, Color(0xFFE74C3C), 'Rp 1.360.000'),
    _SpendingCategory('Transport', 0.42, Color(0xFFE67E22), 'Rp 840.000'),
    _SpendingCategory('Tagihan', 0.55, Color(0xFF9B59B6), 'Rp 1.100.000'),
    _SpendingCategory('Hiburan', 0.25, Color(0xFF1ABC9C), 'Rp 500.000'),
    _SpendingCategory('Belanja', 0.38, Color(0xFF3498DB), 'Rp 760.000'),
  ];

  static const List<_Alert> _alerts = [
    _Alert(
      'Transaksi Tidak Dikenal',
      'Transaksi Rp 1.500.000 terdeteksi dari lokasi baru.',
      Icons.warning_amber_rounded,
      Color(0xFFE74C3C),
      true,
    ),
    _Alert(
      'Batas Pengeluaran',
      'Pengeluaran bulan ini mencapai 80% dari batas anggaran.',
      Icons.trending_up,
      Color(0xFFF39C12),
      false,
    ),
    _Alert(
      'Tagihan Jatuh Tempo',
      'Tagihan kartu kredit jatuh tempo dalam 3 hari.',
      Icons.credit_card,
      Color(0xFF3498DB),
      false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _DashboardTab(transactions: _transactions, categories: _categories, alerts: _alerts),
          _TransactionsTab(transactions: _transactions),
          _AlertsTab(alerts: _alerts),
          _ProfileTab(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFF1A3A6B).withValues(alpha: 0.12),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Dashboard'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long), label: 'Transaksi'),
          NavigationDestination(icon: Icon(Icons.notifications_outlined), selectedIcon: Icon(Icons.notifications), label: 'Notifikasi'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

// ─── Dashboard Tab ────────────────────────────────────────────────────────────

class _DashboardTab extends StatelessWidget {
  const _DashboardTab({
    required this.transactions,
    required this.categories,
    required this.alerts,
  });

  final List<_Transaction> transactions;
  final List<_SpendingCategory> categories;
  final List<_Alert> alerts;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        _buildAppBar(context),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _BalanceCard(),
              const SizedBox(height: 16),
              _QuickStats(),
              const SizedBox(height: 20),
              if (alerts.any((a) => a.isUrgent)) ...[
                _UrgentAlertBanner(alert: alerts.firstWhere((a) => a.isUrgent)),
                const SizedBox(height: 20),
              ],
              _SectionHeader(title: 'Transaksi Terbaru', onSeeAll: () {}),
              const SizedBox(height: 8),
              ...transactions.take(4).map((t) => _TransactionTile(transaction: t)),
              const SizedBox(height: 20),
              _SectionHeader(title: 'Pengeluaran per Kategori', onSeeAll: () {}),
              const SizedBox(height: 12),
              _SpendingChart(categories: categories),
              const SizedBox(height: 20),
              _MonthlyOverviewCard(),
              const SizedBox(height: 24),
            ]),
          ),
        ),
      ],
    );
  }

  SliverAppBar _buildAppBar(BuildContext context) {
    return SliverAppBar(
      backgroundColor: const Color(0xFF0D2B6E),
      foregroundColor: Colors.white,
      floating: true,
      snap: true,
      title: Row(
        children: [
          const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFF1A56DB),
            child: Icon(Icons.person, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Selamat Datang,', style: TextStyle(fontSize: 11, color: Colors.white70)),
              Text('Budi Santoso', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
            ],
          ),
        ],
      ),
      actions: [
        Stack(
          children: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined, color: Colors.white),
              onPressed: () {},
            ),
            Positioned(
              right: 10,
              top: 10,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(color: Color(0xFFE74C3C), shape: BoxShape.circle),
              ),
            ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.info_outline, color: Colors.white),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutPage())),
        ),
      ],
    );
  }
}

// ─── Balance Card ─────────────────────────────────────────────────────────────

class _BalanceCard extends StatefulWidget {
  @override
  State<_BalanceCard> createState() => _BalanceCardState();
}

class _BalanceCardState extends State<_BalanceCard> {
  bool _hidden = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0D2B6E), Color(0xFF1A56DB)],
        ),
        boxShadow: [
          BoxShadow(color: const Color(0xFF1A56DB).withValues(alpha: 0.4), blurRadius: 20, offset: const Offset(0, 8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Saldo', style: TextStyle(color: Colors.white70, fontSize: 13)),
              Row(
                children: [
                  const Icon(Icons.credit_card, color: Colors.white54, size: 16),
                  const SizedBox(width: 6),
                  const Text('•••• •••• •••• 4821', style: TextStyle(color: Colors.white54, fontSize: 12)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                _hidden ? 'Rp ••••••••' : 'Rp 24.750.000',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => setState(() => _hidden = !_hidden),
                child: Icon(_hidden ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: Colors.white54, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text('+2.3% dari bulan lalu', style: TextStyle(color: Color(0xFF4ADE80), fontSize: 12)),
          const SizedBox(height: 20),
          Row(
            children: [
              _CardAction(icon: Icons.north_east, label: 'Transfer'),
              const SizedBox(width: 12),
              _CardAction(icon: Icons.south_west, label: 'Terima'),
              const SizedBox(width: 12),
              _CardAction(icon: Icons.qr_code_scanner, label: 'QRIS'),
              const SizedBox(width: 12),
              _CardAction(icon: Icons.more_horiz, label: 'Lainnya'),
            ],
          ),
        ],
      ),
    );
  }
}

class _CardAction extends StatelessWidget {
  const _CardAction({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
        ],
      ),
    );
  }
}

// ─── Quick Stats ──────────────────────────────────────────────────────────────

class _QuickStats extends StatelessWidget {
  const _QuickStats();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(child: _StatCard(label: 'Pemasukan', value: 'Rp 10,5 Jt', icon: Icons.arrow_downward, color: Color(0xFF27AE60), trend: '+8%')),
        SizedBox(width: 12),
        Expanded(child: _StatCard(label: 'Pengeluaran', value: 'Rp 4,56 Jt', icon: Icons.arrow_upward, color: Color(0xFFE74C3C), trend: '-3%')),
        SizedBox(width: 12),
        Expanded(child: _StatCard(label: 'Tabungan', value: 'Rp 5,94 Jt', icon: Icons.savings, color: Color(0xFF1A56DB), trend: '+15%')),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.trend,
  });
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final String trend;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: color, size: 16),
              ),
              Text(trend, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 10),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), overflow: TextOverflow.ellipsis),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10)),
        ],
      ),
    );
  }
}

// ─── Urgent Alert Banner ──────────────────────────────────────────────────────

class _UrgentAlertBanner extends StatelessWidget {
  const _UrgentAlertBanner({required this.alert});
  final _Alert alert;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEBEB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE74C3C).withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: Color(0xFFE74C3C), size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(alert.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFFC0392B))),
                Text(alert.message, style: const TextStyle(fontSize: 12, color: Color(0xFF7F1D1D))),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(foregroundColor: const Color(0xFFE74C3C), minimumSize: Size.zero, padding: const EdgeInsets.symmetric(horizontal: 8)),
            child: const Text('Lihat', style: TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

// ─── Section Header ───────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.onSeeAll});
  final String title;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0D2B6E))),
        TextButton(
          onPressed: onSeeAll,
          style: TextButton.styleFrom(foregroundColor: const Color(0xFF1A56DB), minimumSize: Size.zero, padding: EdgeInsets.zero),
          child: const Text('Lihat Semua', style: TextStyle(fontSize: 12)),
        ),
      ],
    );
  }
}

// ─── Transaction Tile ─────────────────────────────────────────────────────────

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({required this.transaction});
  final _Transaction transaction;

  @override
  Widget build(BuildContext context) {
    final isPositive = transaction.amount > 0;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: transaction.iconColor.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
            child: Icon(transaction.icon, color: transaction.iconColor, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(transaction.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                Text(transaction.category, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${isPositive ? '+' : ''}${_formatAmount(transaction.amount)}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: isPositive ? const Color(0xFF27AE60) : const Color(0xFFE74C3C),
                ),
              ),
              Text(transaction.time, style: const TextStyle(color: Colors.grey, fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }

  String _formatAmount(int amount) {
    final abs = amount.abs();
    if (abs >= 1000000) {
      return 'Rp ${(abs / 1000000).toStringAsFixed(1)} Jt';
    }
    final str = abs.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) buffer.write('.');
      buffer.write(str[i]);
    }
    return 'Rp $buffer';
  }
}

// ─── Spending Chart ───────────────────────────────────────────────────────────

class _SpendingChart extends StatelessWidget {
  const _SpendingChart({required this.categories});
  final List<_SpendingCategory> categories;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
      ),
      child: Column(
        children: categories.map((c) => _CategoryBar(category: c)).toList(),
      ),
    );
  }
}

class _CategoryBar extends StatelessWidget {
  const _CategoryBar({required this.category});
  final _SpendingCategory category;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(category.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
              Row(
                children: [
                  Text(category.amount, style: TextStyle(fontSize: 12, color: category.color, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 6),
                  Text('${(category.ratio * 100).round()}%', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: category.ratio,
              backgroundColor: category.color.withValues(alpha: 0.15),
              valueColor: AlwaysStoppedAnimation<Color>(category.color),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Monthly Overview Card ────────────────────────────────────────────────────

class _MonthlyOverviewCard extends StatelessWidget {
  const _MonthlyOverviewCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0D2B6E), Color(0xFF1565C0)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: const Color(0xFF0D2B6E).withValues(alpha: 0.3), blurRadius: 16, offset: const Offset(0, 6))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Ringkasan Mei 2026', style: TextStyle(color: Colors.white70, fontSize: 13)),
              Icon(Icons.bar_chart, color: Colors.white54, size: 18),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: const [
              Expanded(child: _MonthlyStat(label: 'Total Masuk', value: 'Rp 10,5 Jt', positive: true)),
              _VerticalDivider(),
              Expanded(child: _MonthlyStat(label: 'Total Keluar', value: 'Rp 4,56 Jt', positive: false)),
              _VerticalDivider(),
              Expanded(child: _MonthlyStat(label: 'Net', value: 'Rp 5,94 Jt', positive: true)),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: 0.43,
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF4ADE80)),
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 6),
          const Text('43% dari pendapatan berhasil ditabung bulan ini', style: TextStyle(color: Colors.white54, fontSize: 11)),
        ],
      ),
    );
  }
}

class _MonthlyStat extends StatelessWidget {
  const _MonthlyStat({required this.label, required this.value, required this.positive});
  final String label;
  final String value;
  final bool positive;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: positive ? const Color(0xFF4ADE80) : const Color(0xFFFF8A8A), fontWeight: FontWeight.bold, fontSize: 13)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 10), textAlign: TextAlign.center),
      ],
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 32, color: Colors.white24);
  }
}

// ─── Transactions Tab ─────────────────────────────────────────────────────────

class _TransactionsTab extends StatelessWidget {
  const _TransactionsTab({required this.transactions});
  final List<_Transaction> transactions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D2B6E),
        title: const Text('Riwayat Transaksi', style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(icon: const Icon(Icons.filter_list, color: Colors.white), onPressed: () {}),
          IconButton(icon: const Icon(Icons.search, color: Colors.white), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF0D2B6E),
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Row(
              children: ['Semua', 'Masuk', 'Keluar', 'Transfer'].map((label) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Chip(
                    label: Text(label, style: const TextStyle(fontSize: 12)),
                    backgroundColor: label == 'Semua' ? Colors.white : Colors.white24,
                    labelStyle: TextStyle(color: label == 'Semua' ? const Color(0xFF0D2B6E) : Colors.white),
                    padding: EdgeInsets.zero,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: transactions.length,
              itemBuilder: (_, i) => _TransactionTile(transaction: transactions[i]),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Alerts Tab ───────────────────────────────────────────────────────────────

class _AlertsTab extends StatelessWidget {
  const _AlertsTab({required this.alerts});
  final List<_Alert> alerts;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D2B6E),
        title: const Text('Notifikasi & Peringatan', style: TextStyle(color: Colors.white)),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Tandai Dibaca', style: TextStyle(color: Colors.white70, fontSize: 12)),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: alerts.length,
        itemBuilder: (_, i) => _AlertCard(alert: alerts[i]),
      ),
    );
  }
}

class _AlertCard extends StatelessWidget {
  const _AlertCard({required this.alert});
  final _Alert alert;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: alert.isUrgent ? Border.all(color: alert.color.withValues(alpha: 0.4), width: 1.5) : null,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8)],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: alert.color.withValues(alpha: 0.12), shape: BoxShape.circle),
            child: Icon(alert.icon, color: alert.color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(alert.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14))),
                    if (alert.isUrgent)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: const Color(0xFFE74C3C), borderRadius: BorderRadius.circular(20)),
                        child: const Text('URGENT', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(alert.message, style: const TextStyle(color: Colors.grey, fontSize: 13, height: 1.4)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: alert.color,
                        side: BorderSide(color: alert.color),
                        minimumSize: const Size(80, 32),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        textStyle: const TextStyle(fontSize: 12),
                      ),
                      child: const Text('Lihat Detail'),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        minimumSize: const Size(60, 32),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        textStyle: const TextStyle(fontSize: 12),
                      ),
                      child: const Text('Abaikan', style: TextStyle(color: Colors.grey)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Profile Tab ──────────────────────────────────────────────────────────────

class _ProfileTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D2B6E),
        title: const Text('Profil', style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
              color: const Color(0xFF0D2B6E),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Color(0xFF1A56DB),
                    child: Icon(Icons.person, color: Colors.white, size: 44),
                  ),
                  const SizedBox(height: 12),
                  const Text('Budi Santoso', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  const Text('ID: BSN-4821-9234', style: TextStyle(color: Colors.white54, fontSize: 13)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0xFF27AE60), borderRadius: BorderRadius.circular(20)),
                    child: const Text('Nasabah Prioritas', style: TextStyle(color: Colors.white, fontSize: 12)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Rekening Saya', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF0D2B6E))),
                  const SizedBox(height: 12),
                  _AccountTile(type: 'Tabungan Reguler', number: '1234-5678-9012', balance: 'Rp 24.750.000', color: const Color(0xFF1A56DB)),
                  _AccountTile(type: 'Tabungan Rencana', number: '9876-5432-1098', balance: 'Rp 15.200.000', color: const Color(0xFF9B59B6)),
                  _AccountTile(type: 'Deposito', number: '1111-2222-3333', balance: 'Rp 50.000.000', color: const Color(0xFF27AE60)),
                  const SizedBox(height: 20),
                  const Text('Pengaturan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF0D2B6E))),
                  const SizedBox(height: 12),
                  _SettingsTile(icon: Icons.notifications_outlined, label: 'Notifikasi'),
                  _SettingsTile(icon: Icons.security, label: 'Keamanan Akun'),
                  _SettingsTile(icon: Icons.fingerprint, label: 'Biometrik'),
                  _SettingsTile(icon: Icons.help_outline, label: 'Bantuan & FAQ'),
                  _SettingsTile(icon: Icons.logout, label: 'Keluar', color: const Color(0xFFE74C3C)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AccountTile extends StatelessWidget {
  const _AccountTile({required this.type, required this.number, required this.balance, required this.color});
  final String type;
  final String number;
  final String balance;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8)],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
            child: Icon(Icons.account_balance, color: color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(type, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                Text(number, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Text(balance, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: color)),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({required this.icon, required this.label, this.color});
  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? const Color(0xFF0D2B6E);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: c, size: 22),
        title: Text(label, style: TextStyle(fontSize: 14, color: c, fontWeight: FontWeight.w500)),
        trailing: Icon(Icons.chevron_right, color: Colors.grey.shade400, size: 20),
        dense: true,
        onTap: () {},
      ),
    );
  }
}

// ─── Data Models ──────────────────────────────────────────────────────────────

class _Transaction {
  const _Transaction(this.name, this.category, this.amount, this.icon, this.iconColor, this.time);
  final String name;
  final String category;
  final int amount;
  final IconData icon;
  final Color iconColor;
  final String time;
}

class _SpendingCategory {
  const _SpendingCategory(this.name, this.ratio, this.color, this.amount);
  final String name;
  final double ratio;
  final Color color;
  final String amount;
}

class _Alert {
  const _Alert(this.title, this.message, this.icon, this.color, this.isUrgent);
  final String title;
  final String message;
  final IconData icon;
  final Color color;
  final bool isUrgent;
}
