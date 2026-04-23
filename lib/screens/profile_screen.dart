import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Saya')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 10),
          // Avatar + nama
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor:
                      const Color(0xFF1565C0).withOpacity(0.12),
                  child: const Icon(Icons.person,
                      size: 60, color: Color(0xFF1565C0)),
                ),
                const SizedBox(height: 14),
                const Text('Budi Santoso',
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('budi@helpdesk.com',
                    style: TextStyle(color: Colors.grey.shade600)),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1565C0).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text('Admin',
                      style: TextStyle(
                        color: Color(0xFF1565C0),
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      )),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),

          // Info detail
          _SectionTitle('Informasi Akun'),
          _InfoTile(Icons.badge_outlined, 'Nama Lengkap', 'Budi Santoso'),
          _InfoTile(Icons.email_outlined, 'Email', 'budi@helpdesk.com'),
          _InfoTile(Icons.person_outline, 'Username', 'admin'),
          _InfoTile(Icons.lock_outlined, 'Role', 'Administrator'),
          const SizedBox(height: 16),

          _SectionTitle('Data Diri'),
          _InfoTile(Icons.badge, 'NIP', '198501012010011001'),
          _InfoTile(Icons.phone_outlined, 'No. HP', '0812-3456-7890'),
          _InfoTile(Icons.business_outlined, 'Divisi', 'IT Support'),
          _InfoTile(Icons.location_city_outlined, 'Instansi',
              'Universitas Airlangga'),
          const SizedBox(height: 24),

          // Tombol edit profil (dummy)
          OutlinedButton.icon(
            icon: const Icon(Icons.edit_outlined),
            label: const Text('Edit Profil'),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('Fitur edit profil (simulasi)')),
              );
            },
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              side: const BorderSide(color: Color(0xFF1565C0)),
            ),
          ),
          const SizedBox(height: 10),

          // Logout
          OutlinedButton.icon(
            icon: const Icon(Icons.logout, color: Colors.red),
            label: const Text('Keluar dari Akun',
                style: TextStyle(color: Colors.red)),
            onPressed: () => _confirmLogout(context),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              side: const BorderSide(color: Colors.red),
            ),
          ),
          const SizedBox(height: 20),

          Center(
            child: Text(
              'E-Ticket Helpdesk v1.0.0\nDIV Teknik Informatika - Unair',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 11, color: Colors.grey.shade400),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Konfirmasi Logout'),
        content: const Text('Apakah kamu yakin ingin keluar dari akun?'),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white),
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                  context, '/login', (_) => false);
            },
            child: const Text('Ya, Keluar'),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(title,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade500,
            letterSpacing: 0.5,
          )),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label, value;
  const _InfoTile(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color(0xFF1565C0)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: TextStyle(
                      fontSize: 11, color: Colors.grey.shade500)),
              Text(value,
                  style: const TextStyle(
                      fontWeight: FontWeight.w500, fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }
}
