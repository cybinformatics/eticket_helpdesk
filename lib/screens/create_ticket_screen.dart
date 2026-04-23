import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/ticket_model.dart';

class CreateTicketScreen extends StatefulWidget {
  const CreateTicketScreen({super.key});

  @override
  State<CreateTicketScreen> createState() => _CreateTicketScreenState();
}

class _CreateTicketScreenState extends State<CreateTicketScreen> {
  final _titleCtrl = TextEditingController();
  final _descCtrl  = TextEditingController();
  String _category = 'Hardware';
  bool _loading = false;
  bool _hasAttachment = false;

  final List<String> _categories = [
    'Hardware',
    'Software',
    'Jaringan',
    'Akun & Akses',
    'Lainnya',
  ];

  void _submit() async {
    if (_titleCtrl.text.trim().isEmpty) {
      _showSnack('Judul tiket wajib diisi!', isError: true);
      return;
    }
    if (_descCtrl.text.trim().isEmpty) {
      _showSnack('Deskripsi wajib diisi!', isError: true);
      return;
    }

    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1));

    // Buat tiket baru dan masukkan ke dummy data
    final newId = 'TKT-${(DummyData.tickets.length + 1).toString().padLeft(3, '0')}';
    final newTicket = Ticket(
      id: newId,
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      status: 'open',
      category: _category,
      createdAt: _getNow(),
      assignedTo: 'Belum ditugaskan',
      comments: [],
    );

    DummyData.tickets.insert(0, newTicket); // tambah di awal list

    if (mounted) {
      setState(() => _loading = false);
      _showSuccessDialog(newId);
    }
  }

  String _getNow() {
    final now = DateTime.now();
    return '${now.day.toString().padLeft(2, '0')} '
        '${_months[now.month - 1]} ${now.year}, '
        '${now.hour.toString().padLeft(2, '0')}:'
        '${now.minute.toString().padLeft(2, '0')}';
  }

  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
    'Jul', 'Ags', 'Sep', 'Okt', 'Nov', 'Des'
  ];

  void _showSuccessDialog(String id) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Color(0xFFE8F5E9),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_circle,
                  color: Colors.green, size: 48),
            ),
            const SizedBox(height: 16),
            const Text('Tiket Berhasil Dibuat!',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('ID Tiket: $id',
                style: TextStyle(
                    color: Colors.grey.shade600, fontSize: 14)),
            const SizedBox(height: 4),
            Text('Tiket kamu sudah dikirim dan akan segera '
                'ditangani oleh tim helpdesk.',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Colors.grey.shade600, fontSize: 13)),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // tutup dialog
                Navigator.pop(context); // kembali ke halaman sebelumnya
              },
              child: const Text('Oke, Kembali'),
            ),
          ),
        ],
      ),
    );
  }

  void _showSnack(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: isError ? Colors.red.shade700 : Colors.green,
    ));
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buat Tiket Baru')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Panduan
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue.shade100),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline,
                      color: Color(0xFF1565C0), size: 18),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Isi form ini dengan jelas agar tim helpdesk '
                      'bisa membantu lebih cepat.',
                      style: TextStyle(
                          fontSize: 12, color: Color(0xFF1565C0)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Judul
            _label('Judul Masalah *'),
            TextField(
              controller: _titleCtrl,
              decoration: const InputDecoration(
                hintText: 'Contoh: Laptop tidak bisa menyala',
                prefixIcon: Icon(Icons.title),
              ),
            ),
            const SizedBox(height: 16),

            // Kategori
            _label('Kategori *'),
            DropdownButtonFormField<String>(
              value: _category,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.category_outlined),
              ),
              items: _categories
                  .map((c) =>
                      DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) => setState(() => _category = v!),
            ),
            const SizedBox(height: 16),

            // Deskripsi
            _label('Deskripsi Masalah *'),
            TextField(
              controller: _descCtrl,
              maxLines: 5,
              maxLength: 500,
              decoration: const InputDecoration(
                hintText: 'Jelaskan masalah secara detail: kapan terjadi, '
                    'gejala yang muncul, sudah dicoba apa saja...',
                alignLabelWithHint: true,
                prefixIcon: Padding(
                  padding: EdgeInsets.only(bottom: 80),
                  child: Icon(Icons.description_outlined),
                ),
              ),
            ),
            const SizedBox(height: 4),

            // Lampiran (simulasi)
            GestureDetector(
              onTap: () {
                setState(() => _hasAttachment = !_hasAttachment);
                _showSnack(_hasAttachment
                    ? 'File simulasi dilampirkan'
                    : 'Lampiran dihapus');
              },
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: _hasAttachment
                      ? Colors.green.shade50
                      : Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: _hasAttachment
                        ? Colors.green
                        : Colors.grey.shade300,
                    style: BorderStyle.solid,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _hasAttachment
                          ? Icons.check_circle
                          : Icons.attach_file,
                      color: _hasAttachment
                          ? Colors.green
                          : Colors.grey.shade600,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      _hasAttachment
                          ? 'screenshot.png (simulasi)'
                          : 'Lampirkan foto/file (opsional)',
                      style: TextStyle(
                        color: _hasAttachment
                            ? Colors.green.shade700
                            : Colors.grey.shade600,
                      ),
                    ),
                    if (_hasAttachment) ...[
                      const Spacer(),
                      const Icon(Icons.close, size: 16, color: Colors.red),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),

            // Tombol submit
            _loading
                ? const Center(child: CircularProgressIndicator())
                : ElevatedButton.icon(
                    icon: const Icon(Icons.send),
                    label: const Text('Kirim Tiket',
                        style: TextStyle(fontSize: 16)),
                    onPressed: _submit,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text,
          style: const TextStyle(
              fontWeight: FontWeight.w500, fontSize: 13)),
    );
  }
}
