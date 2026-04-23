import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/ticket_model.dart';
import 'ticket_list_screen.dart';
import 'ticket_detail_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _navIndex = 0;

  // Halaman untuk BottomNavigationBar
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      _HomeContent(onRefresh: () => setState(() {})),
      const TicketListScreen(isEmbedded: true),
      const ProfilePageInline(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    const titles = ['Dashboard', 'Daftar Tiket', 'Profil Saya'];
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_navIndex]),
        automaticallyImplyLeading: false,
        actions: [
          // Notifikasi dummy
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () => _showNotifPanel(context),
              ),
              Positioned(
                top: 8, right: 8,
                child: Container(
                  width: 8, height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: _pages[_navIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _navIndex,
        selectedItemColor: const Color(0xFF1565C0),
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => _navIndex = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt_outlined),
            activeIcon: Icon(Icons.list_alt),
            label: 'Tiket',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
      floatingActionButton: _navIndex == 1
          ? FloatingActionButton(
              onPressed: () async {
                await Navigator.pushNamed(context, '/create');
                setState(() {}); // refresh setelah buat tiket
              },
              backgroundColor: const Color(0xFF1565C0),
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,
    );
  }

  void _showNotifPanel(BuildContext context) {
    final open = DummyData.tickets
        .where((t) => t.status == 'open')
        .toList();
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Notifikasi',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            if (open.isEmpty)
              const Center(child: Text('Tidak ada tiket menunggu.'))
            else
              ...open.map((t) => ListTile(
                    leading: const Icon(Icons.circle,
                        color: Colors.orange, size: 12),
                    title: Text(t.title,
                        style: const TextStyle(fontSize: 14)),
                    subtitle: Text('Status: ${t.status}',
                        style: const TextStyle(fontSize: 12)),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TicketDetailScreen(ticket: t),
                        ),
                      );
                    },
                  )),
          ],
        ),
      ),
    );
  }
}

// ── Konten utama halaman Home ──────────────────────────
class _HomeContent extends StatelessWidget {
  final VoidCallback onRefresh;
  const _HomeContent({required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    final tickets = DummyData.tickets;
    final open     = tickets.where((t) => t.status == 'open').length;
    final progress = tickets.where((t) => t.status == 'progress').length;
    final done     = tickets.where((t) => t.status == 'done').length;

    // 3 tiket terbaru
    final recent = tickets.take(3).toList();

    return RefreshIndicator(
      onRefresh: () async => onRefresh(),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Sapaan
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Row(
              children: [
                Icon(Icons.waving_hand, color: Colors.yellow, size: 24),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Selamat Datang!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        )),
                    Text('Admin - E-Ticket Helpdesk',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        )),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Judul statistik
          const Text('Statistik Tiket',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              )),
          const SizedBox(height: 12),

          // Kartu statistik
          Row(children: [
            _StatCard('Total', tickets.length, const Color(0xFF1565C0),
                Icons.confirmation_number),
            const SizedBox(width: 8),
            _StatCard('Open', open, Colors.orange, Icons.hourglass_empty),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            _StatCard('Proses', progress, Colors.purple, Icons.sync),
            const SizedBox(width: 8),
            _StatCard('Selesai', done, Colors.green, Icons.check_circle),
          ]),

          const SizedBox(height: 24),

          // Tiket terbaru
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Tiket Terbaru',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  )),
              TextButton(
                onPressed: () {
                  // Pindah ke tab Tiket
                  context
                      .findAncestorStateOfType<_DashboardScreenState>()
                      ?._navIndex;
                },
                child: const Text('Lihat Semua'),
              ),
            ],
          ),
          const SizedBox(height: 8),

          ...recent.map((t) => _MiniTicketCard(ticket: t)),

          const SizedBox(height: 20),

          // Menu cepat
          const Text('Menu Cepat',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              )),
          const SizedBox(height: 12),
          Row(children: [
            _QuickMenu(Icons.add_circle_outline, 'Buat Tiket', () {
              Navigator.pushNamed(context, '/create');
            }),
            const SizedBox(width: 8),
            _QuickMenu(Icons.list_alt, 'Semua Tiket', () {
              Navigator.pushNamed(context, '/tickets');
            }),
            const SizedBox(width: 8),
            _QuickMenu(Icons.person_outline, 'Profil', () {
              Navigator.pushNamed(context, '/profile');
            }),
          ]),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final int value;
  final Color color;
  final IconData icon;

  const _StatCard(this.label, this.value, this.color, this.icon);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value.toString(),
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(label,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    )),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniTicketCard extends StatelessWidget {
  final Ticket ticket;
  const _MiniTicketCard({required this.ticket});

  Color _statusColor(String s) {
    if (s == 'open') return Colors.orange;
    if (s == 'progress') return Colors.blue;
    return Colors.green;
  }

  String _statusLabel(String s) {
    if (s == 'open') return 'Open';
    if (s == 'progress') return 'Proses';
    return 'Selesai';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ticket.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w500)),
                const SizedBox(height: 2),
                Text(ticket.id,
                    style: TextStyle(
                      fontSize: 12, color: Colors.grey.shade500)),
              ],
            ),
          ),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: _statusColor(ticket.status).withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _statusLabel(ticket.status),
              style: TextStyle(
                fontSize: 11,
                color: _statusColor(ticket.status),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickMenu extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickMenu(this.icon, this.label, this.onTap);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            children: [
              Icon(icon, color: const Color(0xFF1565C0), size: 28),
              const SizedBox(height: 6),
              Text(label,
                  style: const TextStyle(
                      fontSize: 11, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Profile inline (untuk tab navbar) ─────────────────
class ProfilePageInline extends StatelessWidget {
  const ProfilePageInline({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 20),
        Center(
          child: Column(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor:
                    const Color(0xFF1565C0).withOpacity(0.15),
                child: const Icon(Icons.person,
                    size: 60, color: Color(0xFF1565C0)),
              ),
              const SizedBox(height: 12),
              const Text('Budi Santoso',
                  style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              Text('budi@helpdesk.com',
                  style: TextStyle(color: Colors.grey.shade600)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF1565C0).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('Admin',
                    style: TextStyle(
                      color: Color(0xFF1565C0),
                      fontWeight: FontWeight.bold,
                    )),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        _InfoRow(Icons.badge, 'NIP', '198501012010011001'),
        _InfoRow(Icons.phone, 'No. HP', '0812-3456-7890'),
        _InfoRow(Icons.business, 'Divisi', 'IT Support'),
        _InfoRow(Icons.location_city, 'Kantor', 'Universitas Airlangga'),
        const SizedBox(height: 28),
        OutlinedButton.icon(
          icon: const Icon(Icons.logout, color: Colors.red),
          label: const Text('Keluar dari Akun',
              style: TextStyle(color: Colors.red)),
          onPressed: () {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text('Konfirmasi Logout'),
                content:
                    const Text('Apakah kamu yakin ingin keluar?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Batal'),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red),
                    onPressed: () {
                      Navigator.pushNamedAndRemoveUntil(
                          context, '/login', (_) => false);
                    },
                    child: const Text('Keluar'),
                  ),
                ],
              ),
            );
          },
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: Colors.red),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label, value;
  const _InfoRow(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF1565C0), size: 20),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label,
                style: TextStyle(
                    fontSize: 11, color: Colors.grey.shade500)),
            Text(value,
                style: const TextStyle(fontWeight: FontWeight.w500)),
          ]),
        ],
      ),
    );
  }
}
