import '../models/ticket_model.dart';

class DummyData {
  // User login dummy
  static const String username = 'admin';
  static const String password = '1234';

  // Daftar tiket
  static List<Ticket> tickets = [
    Ticket(
      id: 'TKT-001',
      title: 'Laptop tidak bisa menyala',
      description:
          'Laptop saya tiba-tiba mati total dan tidak bisa dinyalakan kembali. '
          'Sudah dicoba cas tapi tetap tidak mau nyala. '
          'Lampu indikator juga tidak muncul sama sekali.',
      status: 'open',
      category: 'Hardware',
      createdAt: '08 Apr 2026, 09:00',
      assignedTo: 'Belum ditugaskan',
      comments: [
        'User: Tolong segera dibantu ya pak.',
        'Helpdesk: Tiket sudah kami terima, akan segera diproses.',
      ],
    ),
    Ticket(
      id: 'TKT-002',
      title: 'Tidak bisa akses internet di ruang rapat',
      description:
          'Koneksi WiFi di ruang rapat B tidak bisa diakses sejak pagi tadi. '
          'Sudah coba restart router sendiri tapi tetap tidak tersambung. '
          'Masalah ini mengganggu meeting online jam 10.',
      status: 'progress',
      category: 'Jaringan',
      createdAt: '07 Apr 2026, 08:30',
      assignedTo: 'Budi (Helpdesk)',
      comments: [
        'User: Ini urgent, ada meeting jam 10!',
        'Helpdesk: Sedang dicek dari sisi server, harap tunggu 30 menit.',
        'User: Baik, ditunggu.',
      ],
    ),
    Ticket(
      id: 'TKT-003',
      title: 'Microsoft Excel error saat buka file',
      description:
          'Setiap kali membuka file .xlsx muncul pesan "The file is corrupt". '
          'Sudah dicoba buka di komputer lain tapi hasilnya sama. '
          'File ini berisi data penting laporan bulanan.',
      status: 'done',
      category: 'Software',
      createdAt: '06 Apr 2026, 14:15',
      assignedTo: 'Sari (Helpdesk)',
      comments: [
        'Helpdesk: File sudah berhasil diperbaiki dan dikirim ke email Anda.',
        'User: Sudah bisa dibuka, terima kasih!',
      ],
    ),
    Ticket(
      id: 'TKT-004',
      title: 'Printer lantai 3 tidak mau print',
      description:
          'Printer Canon di lantai 3 menampilkan status offline meski sudah dinyalakan. '
          'Sudah dicoba dari 3 komputer berbeda hasilnya sama. '
          'Lampu printer berkedip merah terus.',
      status: 'open',
      category: 'Hardware',
      createdAt: '08 Apr 2026, 11:20',
      assignedTo: 'Belum ditugaskan',
      comments: [],
    ),
    Ticket(
      id: 'TKT-005',
      title: 'Tidak bisa login email kantor',
      description:
          'Setelah password direset oleh IT minggu lalu, saya tidak bisa login '
          'ke email kantor. Sudah coba password baru tapi tetap salah. '
          'Butuh akses segera untuk keperluan surat menyurat.',
      status: 'progress',
      category: 'Akun & Akses',
      createdAt: '07 Apr 2026, 13:00',
      assignedTo: 'Andi (Admin)',
      comments: [
        'Helpdesk: Sedang kami reset ulang dari server, mohon tunggu.',
      ],
    ),
    Ticket(
      id: 'TKT-006',
      title: 'Komputer sering restart sendiri',
      description:
          'PC di meja kerja saya sering restart tiba-tiba tanpa sebab. '
          'Kejadian ini sudah berlangsung 3 hari. '
          'Dicurigai ada masalah pada RAM atau power supply.',
      status: 'done',
      category: 'Hardware',
      createdAt: '05 Apr 2026, 10:00',
      assignedTo: 'Budi (Helpdesk)',
      comments: [
        'Helpdesk: RAM sudah diganti, komputer dicek normal.',
        'User: Sudah tidak restart lagi, terima kasih!',
      ],
    ),
  ];
}
