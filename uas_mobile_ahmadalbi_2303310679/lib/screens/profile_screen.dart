import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Avatar + nama
          Center(
            child: Column(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF111111),
                  ),
                  child: const Center(
                    child: Text(
                      'AA',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Ahmad Albi',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF111111),
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  '2303310679',
                  style: TextStyle(fontSize: 13, color: Color(0xFF999999)),
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          _section('Identitas'),
          const SizedBox(height: 8),
          _card([
            _row('Nama Lengkap', 'Ahmad Albi Syahputra Dalimunthe'),
            _row('NIM', '2303310679'),
            _row('Program Studi', 'Informatika'),
            _row('Fakultas', 'Ilmu Teknologi dan Komputer'),
            _row('Angkatan', '2023'),
          ]),

          const SizedBox(height: 20),

          _section('Akademik'),
          const SizedBox(height: 8),
          _card([
            _row('Mata Kuliah', 'Pemrograman Aplikasi Mobile'),
            _row('Ujian', 'UAS'),
            _row('Semester', 'Genap 2026'),
            _row('Dosen', 'Alwin Fau S.Kom., M.Kom.'),
          ]),

          const SizedBox(height: 32),

          const Center(
            child: Text(
              'FilmKu v1.0.0',
              style: TextStyle(fontSize: 11, color: Color(0xFFCCCCCC)),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _section(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: Color(0xFF999999),
        letterSpacing: 0.8,
      ),
    );
  }

  Widget _card(List<Widget> rows) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(children: rows),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 13, color: Color(0xFF999999))),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF111111),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
