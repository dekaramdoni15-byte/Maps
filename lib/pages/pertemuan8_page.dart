import 'package:flutter/material.dart';

class Pertemuan8Page extends StatefulWidget {
  const Pertemuan8Page({super.key});

  @override
  State<Pertemuan8Page> createState() => _Pertemuan8PageState();
}

class _Pertemuan8PageState extends State<Pertemuan8Page> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _nimController = TextEditingController();
  final TextEditingController _universitasController = TextEditingController();
  final TextEditingController _jurusanController = TextEditingController();

  final List<String> _daftarUniversitas = [
    'Universitas Pamulang',
    'Universitas Indonesia',
    'Universitas Gadjah Mada',
    'Institut Teknologi Bandung',
    'Universitas Diponegoro',
    'Universitas Brawijaya',
  ];

  final List<String> _daftarJurusan = [
    'Sistem Informasi',
    'Teknik Informatika',
    'Ilmu Komputer',
    'Manajemen Informatika',
    'Teknik Elektro',
    'Akuntansi',
    'Manajemen',
  ];

  final List<String> _daftarJenjang = ['D3', 'S1', 'S2', 'S3'];
  final List<String> _daftarTahunMasuk = ['2020', '2021', '2022', '2023', '2024', '2025'];

  String? _selectedJenjang;
  String? _selectedTahunMasuk;

  void _simpanData() {
    if (_namaController.text.isEmpty ||
        _nimController.text.isEmpty ||
        _universitasController.text.isEmpty ||
        _jurusanController.text.isEmpty ||
        _selectedJenjang == null ||
        _selectedTahunMasuk == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua field wajib diisi!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            const Text('Berhasil!', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Data mahasiswa berhasil disimpan:'),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF3E8FF),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _infoRow(Icons.person, 'Nama', _namaController.text),
                  const SizedBox(height: 6),
                  _infoRow(Icons.badge, 'NIM', _nimController.text),
                  const SizedBox(height: 6),
                  _infoRow(Icons.school, 'Universitas', _universitasController.text),
                  const SizedBox(height: 6),
                  _infoRow(Icons.book, 'Jurusan', _jurusanController.text),
                  const SizedBox(height: 6),
                  _infoRow(Icons.trending_up, 'Jenjang', _selectedJenjang!),
                  const SizedBox(height: 6),
                  _infoRow(Icons.calendar_month, 'Tahun Masuk', _selectedTahunMasuk!),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'OK',
              style: TextStyle(color: Color(0xFF6A0DAD), fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 16, color: const Color(0xFF6A0DAD)),
        const SizedBox(width: 8),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 13, color: Colors.black87),
              children: [
                TextSpan(
                  text: '$label: ',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: value),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Informasi Mahasiswa',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6A0DAD),
                  ),
                ),
                const Divider(color: Color(0xFF6A0DAD)),
                const SizedBox(height: 12),

                // Nama
                _label(Icons.person, 'Nama'),
                TextField(
                  controller: _namaController,
                  decoration: _inputDecor().copyWith(
                    hintText: 'Masukkan nama lengkap',
                  ),
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 16),

                // NIM
                _label(Icons.badge, 'NIM'),
                TextField(
                  controller: _nimController,
                  decoration: _inputDecor().copyWith(
                    hintText: 'Masukkan NIM',
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),

                // Universitas
                _label(Icons.school, 'Universitas'),
                Autocomplete<String>(
                  optionsBuilder: (TextEditingValue val) {
                    if (val.text.isEmpty) return const Iterable<String>.empty();
                    return _daftarUniversitas.where(
                      (e) => e.toLowerCase().contains(val.text.toLowerCase()),
                    );
                  },
                  onSelected: (val) {
                    setState(() => _universitasController.text = val);
                  },
                  fieldViewBuilder: (ctx, ctrl, fn, onSubmit) {
                    return TextField(
                      controller: ctrl,
                      focusNode: fn,
                      onChanged: (v) => _universitasController.text = v,
                      decoration: _inputDecor(),
                    );
                  },
                ),
                const SizedBox(height: 16),

                // Jurusan
                _label(Icons.book, 'Jurusan'),
                Autocomplete<String>(
                  optionsBuilder: (TextEditingValue val) {
                    if (val.text.isEmpty) return const Iterable<String>.empty();
                    return _daftarJurusan.where(
                      (e) => e.toLowerCase().contains(val.text.toLowerCase()),
                    );
                  },
                  onSelected: (val) {
                    setState(() => _jurusanController.text = val);
                  },
                  fieldViewBuilder: (ctx, ctrl, fn, onSubmit) {
                    return TextField(
                      controller: ctrl,
                      focusNode: fn,
                      onChanged: (v) => _jurusanController.text = v,
                      decoration: _inputDecor(),
                    );
                  },
                ),
                const SizedBox(height: 16),

                // Dropdown Jenjang
                _label(Icons.trending_up, 'Jenjang'),
                DropdownButtonFormField<String>(
                  value: _selectedJenjang,
                  hint: const Text('Pilih jenjang pendidikan'),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  items: _daftarJenjang
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedJenjang = v),
                ),
                const SizedBox(height: 16),

                // Dropdown Tahun Masuk
                _label(Icons.calendar_month, 'Tahun Masuk'),
                DropdownButtonFormField<String>(
                  value: _selectedTahunMasuk,
                  hint: const Text('Pilih tahun masuk'),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  items: _daftarTahunMasuk
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedTahunMasuk = v),
                ),
                const SizedBox(height: 24),

                // Tombol Simpan
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _simpanData,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6A0DAD),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: const Text(
                      'Simpan Data',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF6A0DAD), size: 18),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(
              color: Color(0xFF6A0DAD),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecor() {
    return InputDecoration(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF6A0DAD)),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
    );
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _universitasController.dispose();
    _jurusanController.dispose();
    super.dispose();
  }
}