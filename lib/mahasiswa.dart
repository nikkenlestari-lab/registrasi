class Mahasiswa {
  final String nama;
  final String fullname;
  final String email;
  final String noHp;
  final String jenisKelamin;
  final DateTime? tanggalLahir;
  final String username;
  final String password;
  final String alamat;

  const Mahasiswa({
    required this.nama,
    required this.fullname,
    this.email = '',
    this.noHp = '',
    this.jenisKelamin = '',
    this.tanggalLahir,
    this.username = '',
    this.password = '',
    this.alamat = '',
  });

  Mahasiswa copyWith({
    required String nama,
    required String fullname,
    required String email,
    required String noHp,
    required String jenisKelamin,
    required DateTime? tanggalLahir,
    required String username,
    required String password,
    required String alamat,
  }) {
    return Mahasiswa(
      nama: nama,
      fullname: fullname,
      email: email,
      noHp: noHp,
      jenisKelamin: jenisKelamin,
      tanggalLahir: tanggalLahir,
      username: username,
      password: password,
      alamat: alamat,
    );
  }
}