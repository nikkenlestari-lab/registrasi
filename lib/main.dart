import 'package:flutter/material.dart';
import 'anggota_page.dart';
import 'mahasiswa.dart';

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
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1976D2),
        ),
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
    }
  }

  @override
  void dispose() {
    namaController.dispose();
    emailController.dispose();
    noHpController.dispose();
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
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF1976D2),
            ),
          ),
          child: child!,
        );
      },
    );

    if (tanggal != null) {
      setState(() {
        tanggalLahir = tanggal;
      });
    }
  }

  void submitForm() {
    if (!_formKey.currentState!.validate()) return;

    final mahasiswaLama = widget.mahasiswa;
    final mahasiswa = Mahasiswa(
      nama: namaController.text.trim().split(' ').first,
      fullname: namaController.text.trim(),
      email: emailController.text.trim(),
      noHp: noHpController.text.trim(),
      jenisKelamin: jenisKelamin!,
      tanggalLahir: tanggalLahir,
      username: usernameController.text.trim(),
      password: passwordController.text,
      alamat: alamatController.text.trim(),
    );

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

  InputDecoration inputStyle({
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(
        icon,
        color: const Color(0xFF1976D2),
      ),
      filled: true,
      fillColor: const Color(0xFFF5F9FF),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 16,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Color(0xFFD6E7F8),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Color(0xFF1976D2),
          width: 2,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Colors.red,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Colors.red,
          width: 2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF4FF),

      appBar: AppBar(
        backgroundColor: const Color(0xFF1976D2),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          widget.mahasiswa == null ? 'Form Registrasi' : 'Edit Mahasiswa',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: 35,
          vertical: 25,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 350,
            ),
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
                      widget.mahasiswa == null
                          ? 'Data Registrasi'
                          : 'Edit Data Mahasiswa',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF12355B),
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      'Silakan lengkapi data berikut.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 22),

                    // NAMA
                    TextFormField(
                      controller: namaController,
                      decoration: inputStyle(
                        label: 'Nama Lengkap',
                        hint: 'Masukkan nama lengkap',
                        icon: Icons.person_outline,
                      ),
                      validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nama wajib diisi';
                      }

                      if (value.trim().length < 3) {
                        return 'Nama minimal 3 karakter';
                      }

                      return null;
                    },
                    ),

                    const SizedBox(height: 16),

                    // EMAIL
                    TextFormField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: inputStyle(
                        label: 'Email',
                        hint: 'Masukkan email',
                        icon: Icons.email_outlined,
                      ),
                      validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Email wajib diisi';
                      }

                      final email = value.trim();
                      final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

                      if (!emailRegex.hasMatch(email)) {
                        return 'Masukkan email yang valid';
                      }

                      return null;
                    },
                    ),

                    const SizedBox(height: 16),

                    // NOMOR HP
                    TextFormField(
                      controller: noHpController,
                      keyboardType: TextInputType.phone,
                      decoration: inputStyle(
                        label: 'Nomor HP',
                        hint: 'Masukkan nomor HP',
                        icon: Icons.phone_outlined,
                      ),
                      validator: (value) {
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
                    },
                    ),

                    const SizedBox(height: 16),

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

                    const SizedBox(height: 16),

                    // TANGGAL LAHIR
                    TextFormField(
                      readOnly: true,
                      onTap: pilihTanggal,
                      decoration: inputStyle(
                        label: 'Tanggal Lahir',
                        hint: 'Pilih tanggal lahir',
                        icon: Icons.calendar_month_outlined,
                      ),
                      controller: TextEditingController(
                        text: tanggalLahir == null
                            ? ''
                            : '${tanggalLahir!.day}/${tanggalLahir!.month}/${tanggalLahir!.year}',
                      ),
                      validator: (value) {
                        if (tanggalLahir == null) {
                          return 'Tanggal lahir wajib dipilih';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    // USERNAME
                    TextFormField(
                      controller: usernameController,
                      decoration: inputStyle(
                        label: 'Username',
                        hint: 'Masukkan username',
                        icon: Icons.account_circle_outlined,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Username wajib diisi';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    // PASSWORD
                    TextFormField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: inputStyle(
                        label: 'Password',
                        hint: 'Masukkan password',
                        icon: Icons.lock_outline,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Password wajib diisi';
                        }

                        if (value.length < 6) {
                          return 'Password minimal 6 karakter';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 16),

                    // ALAMAT
                    TextFormField(
                      controller: alamatController,
                      maxLines: 3,
                      decoration: inputStyle(
                        label: 'Alamat',
                        hint: 'Masukkan alamat lengkap',
                        icon: Icons.location_on_outlined,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Alamat wajib diisi';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 25),

                    // TOMBOL SUBMIT
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: submitForm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1976D2),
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