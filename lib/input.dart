import 'package:flutter/material.dart';
import 'custom_navbar.dart';
import 'voiceinput.dart';

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  static const primaryColor = Color(0xFF8BC346);

  final TextEditingController komoditasC = TextEditingController();
  final TextEditingController beratC = TextEditingController();
  final TextEditingController lokasiC = TextEditingController();

  bool isValid = false;

  void checkForm() {
    setState(() {
      isValid = komoditasC.text.isNotEmpty &&
          beratC.text.isNotEmpty &&
          lokasiC.text.isNotEmpty;
    });
  }

  @override
  void initState() {
    super.initState();
    komoditasC.addListener(checkForm);
    beratC.addListener(checkForm);
    lokasiC.addListener(checkForm);
  }

  @override
  void dispose() {
    komoditasC.dispose();
    beratC.dispose();
    lokasiC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [

                // 🔙 HEADER
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(Icons.arrow_back),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      "Input Data",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),

                const SizedBox(height: 16),

                // ================= PILIH METODE =================
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: boxStyle(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Pilih Metode Input",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),

                      Row(
                        children: [
                          Expanded(
                            child: methodCard(
                              "Input Manual",
                              "Ketik Data Secara Manual",
                              isActive: true, // ✅ AKTIF DI HALAMAN INI
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: methodCard(
                              "Voice Input",
                              "Menggunakan rekaman suara",
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const VoiceInputPage(),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // ================= FORM =================
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: boxStyle(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const Text("Enter Harvest Details",
                          style: TextStyle(fontWeight: FontWeight.bold)),

                      const SizedBox(height: 16),

                      const Text("Nama Komoditas"),
                      const SizedBox(height: 6),
                      inputField(komoditasC, "Cabai, Tomat, Kentang"),

                      const SizedBox(height: 12),

                      const Text("Berat (kg)"),
                      const SizedBox(height: 6),
                      inputField(beratC, "Masukkan Total Berat"),

                      const SizedBox(height: 12),

                      const Text("Lokasi"),
                      const SizedBox(height: 6),
                      inputField(lokasiC, "Lokasi Pertanian"),

                      const SizedBox(height: 16),

                      GestureDetector(
                        onTap: isValid ? saveData : null,
                        child: Container(
                          width: double.infinity,
                          height: 45,
                          decoration: BoxDecoration(
                            color: isValid
                                ? primaryColor
                                : Colors.grey[300],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              "Simpan Dan Lanjutkan",
                              style: TextStyle(
                                color: isValid
                                    ? Colors.white
                                    : Colors.white70,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // ================= WHATSAPP =================
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green[200],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.chat, color: Colors.green),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Integrasi WhatsApp",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold)),
                            SizedBox(height: 4),
                            Text(
                              "Kirim data panen secara langsung melalui WhatsApp",
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: const CustomNavbar(currentIndex: 2),
    );
  }

  void saveData() {
    String komoditas = komoditasC.text;
    String berat = beratC.text;
    String lokasi = lokasiC.text;

    debugPrint("Komoditas: $komoditas");
    debugPrint("Berat: $berat");
    debugPrint("Lokasi: $lokasi");

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Data berhasil disimpan!"),
      ),
    );
  }

  BoxDecoration boxStyle() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [
        BoxShadow(color: Colors.black12, blurRadius: 6),
      ],
    );
  }

  Widget inputField(TextEditingController controller, String hint) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 12),
        filled: true,
        fillColor: Colors.grey[200],
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  // 🔥 SUDAH SUPPORT ACTIVE STATE
  Widget methodCard(String title, String subtitle,
      {VoidCallback? onTap, bool isActive = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isActive
              ? primaryColor.withOpacity(0.2)
              : Colors.grey[100],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isActive ? primaryColor : Colors.black,
                )),
            const SizedBox(height: 4),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style:
                  const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}