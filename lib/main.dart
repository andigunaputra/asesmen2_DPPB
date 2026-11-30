import 'package:flutter/material.dart';

void main() {
  runApp(const SmartHealthApp());
}

class SmartHealthApp extends StatelessWidget {
  const SmartHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartHealth',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF5F8F8),
      ),
      home: const SplashScreen(),
    );
  }
}

// Soal 1 - splash screen

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    pindahKeBeranda();
  }

  Future<void> pindahKeBeranda() async {
    await Future.delayed(const Duration(seconds: 5));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainNavigation()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF00897B), Color(0xFF4DB6AC)],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.local_hospital, size: 100, color: Colors.white),
            SizedBox(height: 20),
            Text(
              'SmartHealth',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Pelayanan Mudah, Masyarakat Sehat',
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
            SizedBox(height: 35),
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}

// Soal 7 - bottomNavigationBar

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int currentIndex = 0;

  final GlobalKey<FormPendaftaranState> formKey =
      GlobalKey<FormPendaftaranState>();

  void pindahHalaman(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: [
          const BerandaPage(),
          FormPendaftaran(key: formKey),
          const ProfilPage(),
        ],
      ),

      // Soal 6 - bottom App Bar
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (currentIndex == 1)
            BottomAppBar(
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        formKey.currentState?.daftarPasien();
                      },
                      icon: const Icon(Icons.check_circle),
                      label: const Text('Daftar'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        formKey.currentState?.batalkanPendaftaran();
                      },
                      icon: const Icon(Icons.close),
                      label: const Text('Batalkan'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // bottom Navigation bar
          BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: pindahHalaman,
            selectedItemColor: const Color(0xFF00897B),
            unselectedItemColor: Colors.grey,
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
              BottomNavigationBarItem(
                icon: Icon(Icons.assignment),
                label: 'Pendaftaran',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Profil',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Soal 2a - Halaman Beranda

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  Widget layanan(IconData ikon, String judul, String deskripsi, Color warna) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: warna,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(ikon, size: 40, color: const Color(0xFF00897B)),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  judul,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(deskripsi, style: const TextStyle(fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SmartHealth'),
        backgroundColor: const Color.fromARGB(198, 76, 175, 79),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 25),
            const Icon(
              Icons.local_hospital,
              size: 75,
              color: Color(0xFF00897B),
            ),
            const SizedBox(height: 10),
            const Text(
              'Selamat Datang di SmartHealth',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Aplikasi pendaftaran pemeriksaan kesehatan '
                'untuk memudahkan masyarakat mendapatkan '
                'pelayanan kesehatan.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Layanan Kesehatan',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            layanan(
              Icons.medical_information,
              'Pemeriksaan Umum',
              'Pemeriksaan kondisi kesehatan pasien.',
              const Color.fromARGB(185, 237, 98, 98),
            ),
            layanan(
              Icons.medical_services_sharp,
              'Pemeriksaan Gigi',
              'pemeriksaan gigi dan mulut',
              const Color.fromARGB(141, 61, 170, 192),
            ),
            layanan(
              Icons.health_and_safety,
              'Konsultasi Kesehatan',
              'Konsultasi mengenai keluhan kesehatan.',
              const Color.fromARGB(173, 209, 229, 79),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// Soal 3,4dan 5 - Form Pendaftaran

class FormPendaftaran extends StatefulWidget {
  const FormPendaftaran({super.key});

  @override
  State<FormPendaftaran> createState() => FormPendaftaranState();
}

class FormPendaftaranState extends State<FormPendaftaran> {
  //text editing controller
  final TextEditingController namaController = TextEditingController();

  final TextEditingController usiaController = TextEditingController();

  final TextEditingController teleponController = TextEditingController();

  final TextEditingController alamatController = TextEditingController();

  final TextEditingController keluhanController = TextEditingController();

  // Soal 4 - SnackBar dan Validasi
  void daftarPasien() {
    if (namaController.text.trim().isEmpty |
        usiaController.text.trim().isEmpty |
        teleponController.text.trim().isEmpty |
        alamatController.text.trim().isEmpty |
        keluhanController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Seluruh data pasien wajib diisi'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pendaftaran pasien berhasil'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  // Soal 5 - AlertDialog Dinamis
  void batalkanPendaftaran() {
    String namaPasien = namaController.text.trim();

    String pesan;

    if (namaPasien.isEmpty) {
      pesan = 'Apakah Anda yakin ingin mengosongkan form pendaftaran?';
    } else {
      pesan =
          'Apakah Anda yakin ingin membatalkan pendaftaran pasien $namaPasien?';
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Konfirmasi Pembatalan'),
          content: Text(pesan),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Kembali'),
            ),
            ElevatedButton(
              onPressed: () {
                namaController.clear();
                usiaController.clear();
                teleponController.clear();
                alamatController.clear();
                keluhanController.clear();

                Navigator.pop(dialogContext);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Ya, Batalkan'),
            ),
          ],
        );
      },
    );
  }

  Widget inputField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }

  @override
  void dispose() {
    namaController.dispose();
    usiaController.dispose();
    teleponController.dispose();
    alamatController.dispose();
    keluhanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pendaftaran Pasien'),
        backgroundColor: const Color.fromARGB(198, 76, 175, 79),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Form Pendaftaran Pasien',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // nama sama usia
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: inputField(
                    label: 'Nama Pasien',
                    controller: namaController,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: inputField(
                    label: 'Usia',
                    controller: usiaController,
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // nomer telpon
            inputField(
              label: 'Nomor Telepon',
              controller: teleponController,
              keyboardType: TextInputType.phone,
            ),

            const SizedBox(height: 15),

            // alamat
            inputField(label: 'Alamat', controller: alamatController),

            const SizedBox(height: 15),

            // keluhan
            inputField(
              label: 'Keluhan Kesehatan',
              controller: keluhanController,
              maxLines: 4,
            ),

            const SizedBox(height: 20),

            const Text(
              'Pastikan semua data pasien sudah benar '
              'sebelum melakukan pendaftaran !',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// Soal 2b - Halaman profil

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Mahasiswa'),
        backgroundColor: const Color.fromARGB(198, 76, 175, 79),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Color(0xFFE0F2F1),
                  child: Icon(Icons.person, size: 65, color: Colors.green),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Profil Mahasiswa',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 25),

                // identitas Profil
                infoProfil('Nama', 'Andi Guna Putra'),
                infoProfil('NIM', '707012500106'),
                infoProfil('Kelas', '49-03'),
                infoProfil('Program Studi', 'D4 Sistem Informasi Kota Cerdas'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget infoProfil(String judul, String isi) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              judul,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const Text(': '),
          Expanded(flex: 3, child: Text(isi)),
        ],
      ),
    );
  }
}
