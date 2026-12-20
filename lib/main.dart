import 'package:flutter/material.dart';

import 'anggota_page.dart';
import 'mahasiswa.dart';

/// Warna utama aplikasi, dipakai pada tema, form, dan tombol.
const Color _warnaUtama = Color(0xFF1976D2);

/// Jarak vertikal standar antar field pada form.
const SizedBox _jarakField = SizedBox(height: 16);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Form Registrasi',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: _warnaUtama),
      ),
      home: const FormRegistrasi(),
    );
  }
}

class FormRegistrasi extends StatefulWidget {
  final Mahasiswa? mahasiswa;

  const FormRegistrasi({super.key, this.mahasiswa});

  @override
  State<FormRegistrasi> createState() => _FormRegistrasiState();
}

class _FormRegistrasiState extends State<FormRegistrasi> {
  final _formKey = GlobalKey<FormState>();

  final namaController = TextEditingController();
  final emailController = TextEditingController();
  final noHpController = TextEditingController();
  final tanggalLahirController = TextEditingController();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final alamatController = TextEditingController();

  String? jenisKelamin;
  DateTime? tanggalLahir;

  @override
  void initState() {
    super.initState();
    final mahasiswa = widget.mahasiswa;
    if (mahasiswa != null) {
      namaController.text = mahasiswa.fullname;
      emailController.text = mahasiswa.email;
      noHpController.text = mahasiswa.noHp;
      usernameController.text = mahasiswa.username;
      passwordController.text = mahasiswa.password;
      alamatController.text = mahasiswa.alamat;
      jenisKelamin = mahasiswa.jenisKelamin.isEmpty
          ? null
          : mahasiswa.jenisKelamin;
      tanggalLahir = mahasiswa.tanggalLahir;
      if (tanggalLahir != null) {
        tanggalLahirController.text = formatTanggal(tanggalLahir);
      }
    }
  }

  @override
  void dispose() {
    namaController.dispose();
    emailController.dispose();
    noHpController.dispose();
    tanggalLahirController.dispose();
    usernameController.dispose();
    passwordController.dispose();
    alamatController.dispose();
    super.dispose();
  }

  Future<void> pilihTanggal() async {
    final DateTime? tanggal = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: _warnaUtama),
          ),
          child: child!,
        );
      },
    );

    if (tanggal != null) {
      setState(() {
        tanggalLahir = tanggal;
        tanggalLahirController.text = formatTanggal(tanggal);
      });
    }
  }

  /// Memvalidasi form, lalu mengirim data mahasiswa yang diisi.
  ///
  /// Tidak melakukan apa-apa jika form belum valid. Hasil pengiriman
  /// bergantung pada mode form, lihat [_kirimHasil].
  void submitForm() {
    final form = _formKey.currentState;
    if (form == null || !form.validate()) return;

    final jenisTerpilih = jenisKelamin;
    if (jenisTerpilih == null) return;

    _kirimHasil(_buatMahasiswa(jenisTerpilih));
  }

  /// Membuat objek [Mahasiswa] dari isian form dengan spasi yang sudah dirapikan.
  ///
  /// Nama panggilan [Mahasiswa.nama] diambil dari kata pertama nama lengkap.
  Mahasiswa _buatMahasiswa(String jenis) {
    final namaLengkap = namaController.text.trim();

    return Mahasiswa(
      nama: namaLengkap.split(' ').first,
      fullname: namaLengkap,
      email: emailController.text.trim(),
      noHp: noHpController.text.trim(),
      jenisKelamin: jenis,
      tanggalLahir: tanggalLahir,
      username: usernameController.text.trim(),
      password: passwordController.text,
      alamat: alamatController.text.trim(),
    );
  }

  /// Mengirim [mahasiswa] sesuai mode form.
  ///
  /// Mode tambah mengganti halaman ini dengan [AnggotaPage]. Mode ubah
  /// menutup halaman ini dan mengembalikan data ke pemanggil.
  void _kirimHasil(Mahasiswa mahasiswa) {
    if (widget.mahasiswa == null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => AnggotaPage(mahasiswaBaru: mahasiswa),
        ),
      );
    } else {
      Navigator.pop(context, mahasiswa);
    }
  }

  String? _validasiNama(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Nama wajib diisi';
    }

    if (value.trim().length < 3) {
      return 'Nama minimal 3 karakter';
    }

    return null;
  }

  String? _validasiEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email wajib diisi';
    }

    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

    if (!emailRegex.hasMatch(value.trim())) {
      return 'Masukkan email yang valid';
    }

    return null;
  }

  String? _validasiNoHp(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Nomor HP wajib diisi';
    }

    final nomor = value.trim();

    if (!RegExp(r'^[0-9]+$').hasMatch(nomor)) {
      return 'Nomor HP hanya boleh berisi angka';
    }

    if (nomor.length < 10 || nomor.length > 13) {
      return 'Nomor HP harus 10-13 digit';
    }

    return null;
  }

  String? _validasiPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password wajib diisi';
    }

    if (value.length < 6) {
      return 'Password minimal 6 karakter';
    }

    return null;
  }

  /// Validator umum untuk field yang hanya wajib diisi.
  String? _validasiWajib(String? value, String pesan) {
    if (value == null || value.isEmpty) {
      return pesan;
    }

    return null;
  }

  InputDecoration inputStyle({
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon, color: _warnaUtama),
      filled: true,
      fillColor: const Color(0xFFF5F9FF),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFD6E7F8)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _warnaUtama, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.red, width: 2),
      ),
    );
  }

  /// Membangun satu [TextFormField] dengan gaya form ini.
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType? keyboardType,
    bool obscureText = false,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      maxLines: maxLines,
      decoration: inputStyle(label: label, hint: hint, icon: icon),
      validator: validator,
    );
  }

  @override
  Widget build(BuildContext context) {
    final sedangMengubah = widget.mahasiswa != null;

    return Scaffold(
      backgroundColor: const Color(0xFFEAF4FF),
      appBar: AppBar(
        backgroundColor: _warnaUtama,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          sedangMengubah ? 'Edit Mahasiswa' : 'Form Registrasi',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 25),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 350),
            child: Form(
              key: _formKey,
              child: Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withValues(alpha: 0.12),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // JUDUL FORM
                    Text(
                      sedangMengubah
                          ? 'Edit Data Mahasiswa'
                          : 'Data Registrasi',
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF12355B),
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Silakan lengkapi data berikut.',
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                    const SizedBox(height: 22),

                    // NAMA
                    _buildTextField(
                      controller: namaController,
                      label: 'Nama Lengkap',
                      hint: 'Masukkan nama lengkap',
                      icon: Icons.person_outline,
                      validator: _validasiNama,
                    ),
                    _jarakField,

                    // EMAIL
                    _buildTextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      label: 'Email',
                      hint: 'Masukkan email',
                      icon: Icons.email_outlined,
                      validator: _validasiEmail,
                    ),
                    _jarakField,

                    // NOMOR HP
                    _buildTextField(
                      controller: noHpController,
                      keyboardType: TextInputType.phone,
                      label: 'Nomor HP',
                      hint: 'Masukkan nomor HP',
                      icon: Icons.phone_outlined,
                      validator: _validasiNoHp,
                    ),
                    _jarakField,

                    // JENIS KELAMIN
                    DropdownButtonFormField<String>(
                      initialValue: jenisKelamin,
                      isExpanded: true,
                      decoration: inputStyle(
                        label: 'Jenis Kelamin',
                        hint: 'Pilih jenis kelamin',
                        icon: Icons.wc_outlined,
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'Laki-laki',
                          child: Text('Laki-laki'),
                        ),
                        DropdownMenuItem(
                          value: 'Perempuan',
                          child: Text('Perempuan'),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          jenisKelamin = value;
                        });
                      },
                      validator: (value) {
                        if (value == null) {
                          return 'Jenis kelamin wajib dipilih';
                        }
                        return null;
                      },
                    ),
                    _jarakField,

                    // TANGGAL LAHIR
                    TextFormField(
                      readOnly: true,
                      onTap: pilihTanggal,
                      controller: tanggalLahirController,
                      decoration: inputStyle(
                        label: 'Tanggal Lahir',
                        hint: 'Pilih tanggal lahir',
                        icon: Icons.calendar_month_outlined,
                      ),
                      validator: (_) {
                        if (tanggalLahir == null) {
                          return 'Tanggal lahir wajib dipilih';
                        }
                        return null;
                      },
                    ),
                    _jarakField,

                    // USERNAME
                    _buildTextField(
                      controller: usernameController,
                      label: 'Username',
                      hint: 'Masukkan username',
                      icon: Icons.account_circle_outlined,
                      validator: (value) =>
                          _validasiWajib(value, 'Username wajib diisi'),
                    ),
                    _jarakField,

                    // PASSWORD
                    _buildTextField(
                      controller: passwordController,
                      obscureText: true,
                      label: 'Password',
                      hint: 'Masukkan password',
                      icon: Icons.lock_outline,
                      validator: _validasiPassword,
                    ),
                    _jarakField,

                    // ALAMAT
                    _buildTextField(
                      controller: alamatController,
                      maxLines: 3,
                      label: 'Alamat',
                      hint: 'Masukkan alamat lengkap',
                      icon: Icons.location_on_outlined,
                      validator: (value) =>
                          _validasiWajib(value, 'Alamat wajib diisi'),
                    ),
                    const SizedBox(height: 25),

                    // TOMBOL SUBMIT
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: submitForm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _warnaUtama,
                          foregroundColor: Colors.white,
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'SUBMIT',
                          style: TextStyle(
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
        ),
      ),
    );
  }
}
