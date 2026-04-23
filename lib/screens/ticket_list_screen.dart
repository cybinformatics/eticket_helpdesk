import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/ticket_model.dart';
import 'ticket_detail_screen.dart';

class TicketListScreen extends StatefulWidget {
  final bool isEmbedded; // true = dipakai sebagai tab di Dashboard
  const TicketListScreen({super.key, this.isEmbedded = false});

  @override
  State<TicketListScreen> createState() => _TicketListScreenState();
}

class _TicketListScreenState extends State<TicketListScreen> {
  String _filter = 'semua'; // 'semua' | 'open' | 'progress' | 'done'
  String _search = '';

  List<Ticket> get _filteredTickets {
    return DummyData.tickets.where((t) {
      final matchStatus =
          _filter == 'semua' || t.status == _filter;
      final matchSearch = _search.isEmpty ||
          t.title.toLowerCase().contains(_search.toLowerCase()) ||
          t.id.toLowerCase().contains(_search.toLowerCase());
      return matchStatus && matchSearch;
    }).toList();
  }

  Color _statusColor(String s) {
    if (s == 'open') return Colors.orange;
    if (s == 'progress') return Colors.blue;
    return Colors.green;
  }

  IconData _statusIcon(String s) {
    if (s == 'open') return Icons.radio_button_unchecked;
    if (s == 'progress') return Icons.sync;
    return Icons.check_circle;
  }

  String _statusLabel(String s) {
    if (s == 'open') return 'Open';
    if (s == 'progress') return 'Proses';
    return 'Selesai';
  }

  @override
  Widget build(BuildContext context) {
    final tickets = _filteredTickets;

    Widget body = Column(
      children: [
        // Search bar
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
          child: TextField(
            onChanged: (v) => setState(() => _search = v),
            decoration: InputDecoration(
              hintText: 'Cari tiket atau ID...',
              prefixIcon: const Icon(Icons.search),
              contentPadding: EdgeInsets.zero,
              suffixIcon: _search.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => setState(() => _search = ''),
                    )
                  : null,
            ),
          ),
        ),

        // Filter chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: ['semua', 'open', 'progress', 'done']
                .map((f) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(_chipLabel(f)),
                        selected: _filter == f,
                        onSelected: (_) => setState(() => _filter = f),
                        selectedColor: const Color(0xFF1565C0),
                        labelStyle: TextStyle(
                          color: _filter == f
                              ? Colors.white
                              : Colors.grey.shade700,
                        ),
                        checkmarkColor: Colors.white,
                      ),
                    ))
                .toList(),
          ),
        ),
        const SizedBox(height: 4),

        // Jumlah hasil
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              '${tickets.length} tiket ditemukan',
              style: TextStyle(
                  fontSize: 12, color: Colors.grey.shade600),
            ),
          ),
        ),

        // List
        Expanded(
          child: tickets.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.inbox,
                          size: 60, color: Colors.grey.shade300),
                      const SizedBox(height: 12),
                      Text('Tidak ada tiket',
                          style:
                              TextStyle(color: Colors.grey.shade500)),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 80),
                  itemCount: tickets.length,
                  itemBuilder: (ctx, i) {
                    final t = tickets[i];
                    return GestureDetector(
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TicketDetailScreen(ticket: t),
                          ),
                        );
                        setState(() {}); // refresh setelah balik
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border:
                              Border.all(color: Colors.grey.shade200),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              // Baris atas: ID + badge status
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(t.id,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey.shade500,
                                        fontWeight: FontWeight.w500,
                                      )),
                                  _StatusBadge(t.status),
                                ],
                              ),
                              const SizedBox(height: 6),

                              // Judul
                              Text(
                                t.title,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 6),

                              // Deskripsi singkat
                              Text(
                                t.description,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 10),

                              // Baris bawah: kategori + tanggal + assign
                              Row(
                                children: [
                                  Icon(Icons.category_outlined,
                                      size: 13,
                                      color: Colors.grey.shade400),
                                  const SizedBox(width: 4),
                                  Text(t.category,
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: Colors.grey.shade500)),
                                  const Spacer(),
                                  Icon(Icons.access_time,
                                      size: 13,
                                      color: Colors.grey.shade400),
                                  const SizedBox(width: 4),
                                  Text(t.createdAt,
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: Colors.grey.shade500)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );

    // Kalau dipakai standalone (bukan sebagai tab)
    if (!widget.isEmbedded) {
      return Scaffold(
        appBar: AppBar(title: const Text('Daftar Tiket')),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            await Navigator.pushNamed(context, '/create');
            setState(() {});
          },
          backgroundColor: const Color(0xFF1565C0),
          child: const Icon(Icons.add, color: Colors.white),
        ),
        body: body,
      );
    }

    return body;
  }

  String _chipLabel(String f) {
    switch (f) {
      case 'semua': return 'Semua';
      case 'open': return 'Open';
      case 'progress': return 'Proses';
      case 'done': return 'Selesai';
      default: return f;
    }
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge(this.status);

  @override
  Widget build(BuildContext context) {
    Color color;
    String label;
    IconData icon;
    switch (status) {
      case 'open':
        color = Colors.orange; label = 'Open'; icon = Icons.circle_outlined;
        break;
      case 'progress':
        color = Colors.blue; label = 'Proses'; icon = Icons.sync;
        break;
      default:
        color = Colors.green; label = 'Selesai'; icon = Icons.check_circle;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 12),
          const SizedBox(width: 4),
          Text(label,
              style: TextStyle(
                fontSize: 11,
                color: color,
                fontWeight: FontWeight.bold,
              )),
        ],
      ),
    );
  }
}
