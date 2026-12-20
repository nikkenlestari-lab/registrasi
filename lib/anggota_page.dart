import 'package:flutter/material.dart';

import 'main.dart';
import 'mahasiswa.dart';

/// Aksi yang tersedia pada menu titik tiga di setiap kartu anggota.
enum _AksiAnggota { ubah, hapus }

class AnggotaPage extends StatefulWidget {
  final Mahasiswa? mahasiswaBaru;

  const AnggotaPage({super.key, this.mahasiswaBaru});

  @override
  State<AnggotaPage> createState() => _AnggotaPageState();
}

class _AnggotaPageState extends State<AnggotaPage> {
  late final List<Mahasiswa> anggota;

  // DATA ANGGOTA KELOMPOK
  // Nanti data di bawah ini bisa kamu ganti
  final List<Mahasiswa> dataAwal = [
    Mahasiswa(
      nama: 'Naufal',
      fullname: 'Muh. Naufal Prayata Falah',
      email: 'naufal@gmail.com',
      noHp: '08123456789',
      jenisKelamin: 'Laki-laki',
      tanggalLahir: DateTime(2002, 1, 1),
      username: 'naufal',
      password: '123456',
      alamat: 'jember',
    ),
    Mahasiswa(
      nama: 'Adit',
      fullname: 'Aditya Alif Fahresi',
      email: 'adit@gmail.com',
      noHp: '08123456789',
      jenisKelamin: 'Laki-laki',
      tanggalLahir: DateTime(2002, 1, 1),
      username: 'adit',
      password: '123456',
      alamat: 'surabaya',
    ),
    Mahasiswa(
      nama: 'Niken',
      fullname: 'Niken Putri Lestari',
      email: 'niken@gmail.com',
      noHp: '08123456789',
      jenisKelamin: 'Perempuan',
      tanggalLahir: DateTime(2002, 1, 1),
      username: 'niken',
      password: '123456',
      alamat: 'malang',
    ),
    Mahasiswa(
      nama: 'Adi',
      fullname: 'Tomas Andrian Adi Putra',
      email: 'adi@gmail.com',
      noHp: '08123456789',
      jenisKelamin: 'Laki-laki',
      tanggalLahir: DateTime(2002, 1, 1),
      username: 'adi',
      password: '123456',
      alamat: 'jember',
    ),
    Mahasiswa(
      nama: 'Nadhif',
      fullname: 'Muhammad Nadhif An-Nabil',
      email: 'nadhif@gmail.com',
      noHp: '08123456789',
      jenisKelamin: 'Laki-laki',
      tanggalLahir: DateTime(2002, 1, 1),
      username: 'nadhif',
      password: '123456',
      alamat: 'jember',
    ),
    Mahasiswa(
      nama: 'Ricki',
      fullname: 'Ricki Whida Setiawan',
      email: 'ricki@gmail.com',
      noHp: '08123456789',
      jenisKelamin: 'Laki-laki',
      tanggalLahir: DateTime(2002, 1, 1),
      username: 'ricki',
      password: '123456',
      alamat: '',
    ),
  ];

  @override
  void initState() {
    super.initState();

    anggota = [...dataAwal];

    if (widget.mahasiswaBaru != null) {
      anggota.add(widget.mahasiswaBaru!);
    }
  }

  Future<void> editMahasiswa(int index) async {
    final mahasiswaBaru = await Navigator.push<Mahasiswa>(
      context,
      MaterialPageRoute(
        builder: (context) => FormRegistrasi(mahasiswa: anggota[index]),
      ),
    );

    if (mahasiswaBaru != null && mounted) {
      setState(() {
        anggota[index] = mahasiswaBaru;
      });
    }
  }

  Future<void> hapusMahasiswa(int index) async {
    final hapus = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus mahasiswa?'),
        content: Text('Data ${anggota[index].fullname} akan dihapus.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (hapus == true && mounted) {
      setState(() {
        anggota.removeAt(index);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Anggota')),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: anggota.length,
          itemBuilder: (context, index) => _buildKartuAnggota(index),
        ),
      ),
    );
  }

  /// Membangun kartu ringkasan untuk anggota pada posisi [index].
  ///
  /// Password sengaja tidak ditampilkan agar kredensial tidak terlihat
  /// di layar.
  Widget _buildKartuAnggota(int index) {
    final mahasiswa = anggota[index];

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(child: Text('${index + 1}')),
        title: Text(mahasiswa.fullname),
        subtitle: Text(
          'Email: ${mahasiswa.email}\n'
          'Nomor HP: ${mahasiswa.noHp}\n'
          'Jenis Kelamin: ${mahasiswa.jenisKelamin}\n'
          'Tanggal Lahir: ${formatTanggal(mahasiswa.tanggalLahir)}\n'
          'Username: ${mahasiswa.username}\n'
          'Alamat: ${mahasiswa.alamat}',
        ),
        isThreeLine: true,
        trailing: PopupMenuButton<_AksiAnggota>(
          onSelected: (aksi) {
            switch (aksi) {
              case _AksiAnggota.ubah:
                editMahasiswa(index);
              case _AksiAnggota.hapus:
                hapusMahasiswa(index);
            }
          },
          itemBuilder: (context) => const [
            PopupMenuItem(
              value: _AksiAnggota.ubah,
              child: ListTile(
                leading: Icon(Icons.edit_outlined),
                title: Text('Ubah'),
              ),
            ),
            PopupMenuItem(
              value: _AksiAnggota.hapus,
              child: ListTile(
                leading: Icon(Icons.delete_outline),
                title: Text('Hapus'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
