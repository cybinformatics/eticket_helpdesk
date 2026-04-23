import 'package:flutter/material.dart';
import '../models/ticket_model.dart';

class TicketDetailScreen extends StatefulWidget {
  final Ticket ticket;
  const TicketDetailScreen({super.key, required this.ticket});

  @override
  State<TicketDetailScreen> createState() => _TicketDetailScreenState();
}

class _TicketDetailScreenState extends State<TicketDetailScreen> {
  final _commentCtrl = TextEditingController();
  late List<String> _comments;
  late String _currentStatus;

  @override
  void initState() {
    super.initState();
    _comments      = List.from(widget.ticket.comments);
    _currentStatus = widget.ticket.status;
  }

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  void _addComment() {
    final text = _commentCtrl.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _comments.add('Admin: $text');
      widget.ticket.comments as dynamic;
    });
    _commentCtrl.clear();
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Komentar ditambahkan'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _changeStatus(String newStatus) {
    setState(() {
      _currentStatus = newStatus;
      widget.ticket.status = newStatus; // update dummy data
    });
    Navigator.pop(context); // tutup dialog/sheet
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Status diubah ke: ${_statusLabel(newStatus)}'),
        backgroundColor: _statusColor(newStatus),
      ),
    );
  }

  void _showChangeStatus() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Ubah Status Tiket',
                style: TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _StatusOption('open', 'Open', Colors.orange,
                Icons.circle_outlined, _changeStatus),
            _StatusOption('progress', 'Sedang Diproses', Colors.blue,
                Icons.sync, _changeStatus),
            _StatusOption('done', 'Selesai', Colors.green,
                Icons.check_circle, _changeStatus),
          ],
        ),
      ),
    );
  }

  Color _statusColor(String s) {
    if (s == 'open') return Colors.orange;
    if (s == 'progress') return Colors.blue;
    return Colors.green;
  }

  String _statusLabel(String s) {
    if (s == 'open') return 'Open';
    if (s == 'progress') return 'Sedang Diproses';
    return 'Selesai';
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.ticket;
    return Scaffold(
      appBar: AppBar(
        title: Text(t.id),
        actions: [
          // Tombol ubah status (fitur Admin/Helpdesk)
          IconButton(
            icon: const Icon(Icons.edit_note),
            tooltip: 'Ubah Status',
            onPressed: _showChangeStatus,
          ),
        ],
      ),
      body: Column(
        children: [
          // ── Konten scrollable ─────────────────────────
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Header kartu tiket
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Judul + status
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              t.title,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: _statusColor(_currentStatus)
                                  .withOpacity(0.12),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              _statusLabel(_currentStatus),
                              style: TextStyle(
                                color: _statusColor(_currentStatus),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const Divider(height: 1),
                      const SizedBox(height: 14),

                      // Info baris
                      _InfoRow2(Icons.tag, 'ID Tiket', t.id),
                      _InfoRow2(Icons.category_outlined, 'Kategori', t.category),
                      _InfoRow2(Icons.access_time, 'Dibuat', t.createdAt),
                      _InfoRow2(Icons.person_outline, 'Ditangani', t.assignedTo),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Tracking status
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Tracking Status',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(height: 14),
                      _TrackStep('Tiket Dibuat', true, isFirst: true),
                      _TrackStep('Diterima Helpdesk',
                          _currentStatus == 'progress' ||
                              _currentStatus == 'done'),
                      _TrackStep('Sedang Diproses',
                          _currentStatus == 'progress' ||
                              _currentStatus == 'done'),
                      _TrackStep('Selesai',
                          _currentStatus == 'done', isLast: true),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Deskripsi
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Deskripsi Masalah',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(height: 10),
                      Text(t.description,
                          style: TextStyle(
                            height: 1.5,
                            color: Colors.grey.shade700,
                          )),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Komentar
                const Text('Komentar & Diskusi',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 10),

                if (_comments.isEmpty)
                  Center(
                    child: Text('Belum ada komentar',
                        style: TextStyle(color: Colors.grey.shade400)),
                  )
                else
                  ..._comments.map((c) => _CommentBubble(c)),

                const SizedBox(height: 80), // ruang untuk input
              ],
            ),
          ),

          // ── Input komentar (tetap di bawah) ──────────
          Container(
            padding: EdgeInsets.only(
              left: 12,
              right: 12,
              top: 10,
              bottom: MediaQuery.of(context).viewInsets.bottom + 10,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _commentCtrl,
                    decoration: const InputDecoration(
                      hintText: 'Tulis komentar...',
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                    ),
                    onSubmitted: (_) => _addComment(),
                  ),
                ),
                const SizedBox(width: 8),
                Material(
                  color: const Color(0xFF1565C0),
                  borderRadius: BorderRadius.circular(10),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: _addComment,
                    child: const Padding(
                      padding: EdgeInsets.all(12),
                      child: Icon(Icons.send, color: Colors.white, size: 20),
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

// ── Widget kecil ──────────────────────────────────────
class _InfoRow2 extends StatelessWidget {
  final IconData icon;
  final String label, value;
  const _InfoRow2(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: Colors.grey.shade400),
          const SizedBox(width: 8),
          Text('$label: ',
              style: TextStyle(
                  fontSize: 13, color: Colors.grey.shade500)),
          Expanded(
            child: Text(value,
                style: const TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }
}

class _TrackStep extends StatelessWidget {
  final String label;
  final bool active;
  final bool isFirst;
  final bool isLast;

  const _TrackStep(this.label, this.active,
      {this.isFirst = false, this.isLast = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: active ? const Color(0xFF1565C0) : Colors.grey.shade200,
              border: Border.all(
                color: active ? const Color(0xFF1565C0) : Colors.grey.shade300,
                width: 2,
              ),
            ),
            child: active
                ? const Icon(Icons.check, size: 12, color: Colors.white)
                : null,
          ),
          if (!isLast)
            Container(
              width: 2,
              height: 28,
              color: active ? const Color(0xFF1565C0) : Colors.grey.shade200,
            ),
        ]),
        const SizedBox(width: 12),
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight:
                  active ? FontWeight.w600 : FontWeight.normal,
              color: active
                  ? const Color(0xFF1565C0)
                  : Colors.grey.shade400,
            ),
          ),
        ),
      ],
    );
  }
}

class _CommentBubble extends StatelessWidget {
  final String comment;
  const _CommentBubble(this.comment);

  @override
  Widget build(BuildContext context) {
    final isAdmin = comment.toLowerCase().startsWith('admin') ||
        comment.toLowerCase().startsWith('helpdesk');
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isAdmin
            ? const Color(0xFF1565C0).withOpacity(0.06)
            : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isAdmin
              ? const Color(0xFF1565C0).withOpacity(0.2)
              : Colors.grey.shade200,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: isAdmin
                ? const Color(0xFF1565C0)
                : Colors.grey.shade400,
            child: Icon(
              isAdmin ? Icons.support_agent : Icons.person,
              size: 14,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              comment,
              style: const TextStyle(fontSize: 13, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusOption extends StatelessWidget {
  final String status, label;
  final Color color;
  final IconData icon;
  final void Function(String) onTap;

  const _StatusOption(
      this.status, this.label, this.color, this.icon, this.onTap);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(label),
      onTap: () => onTap(status),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    );
  }
}
