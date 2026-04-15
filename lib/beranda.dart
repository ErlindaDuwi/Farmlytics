import 'package:flutter/material.dart';
import 'custom_navbar.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  static const primaryColor = Color(0xFF8BC346);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🔰 HEADER
            Stack(
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 50, 20, 25),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFF79AF3A),
                        Color(0xFF8BC346),
                        Color(0xFFCFF8A6),
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(35),
                      bottomRight: Radius.circular(35),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          const Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Hi Erlinda",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Agricultural Management",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          const CircleAvatar(
                            backgroundColor: Colors.white,
                            child: Icon(Icons.notifications,
                                color: Colors.grey),
                          )
                        ],
                      ),

                      const SizedBox(height: 20),

                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 45,
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.search, size: 20),
                                  SizedBox(width: 8),
                                  Text("Search here...",
                                      style: TextStyle(fontSize: 12))
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            height: 45,
                            width: 45,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.filter_alt,
                              color: Colors.grey,
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),

                // 🔸 POLKADOT
                Positioned(
                  left: 5,
                  top: 30,
                  child: Column(
                    children: List.generate(18, (index) {
                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        width: index % 2 == 0 ? 6 : 4,
                        height: index % 2 == 0 ? 6 : 4,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.4),
                          shape: BoxShape.circle,
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 🔽 CONTENT
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // 🔹 STATUS
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: const DecorationImage(
                        image: AssetImage("assets/sayur.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.all(12),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Status Aktivitas",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                          SizedBox(height: 6),
                          Text("Field Officer • Zona Barat",
                              style: TextStyle(color: Colors.white70)),
                          SizedBox(height: 4),
                          Text("Kamis, Maret 20, 2026",
                              style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11)),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // 🔹 BUTTON
                  Container(
                    width: double.infinity,
                    height: 45,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE5E5E5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.add, color: Colors.black54),
                        const SizedBox(width: 5),
                        Text("Record Panen",
                            style: TextStyle(color: Colors.grey[700])),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 🔹 TITLE
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black,
                      ),
                      children: [
                        TextSpan(text: "Aktivitas "),
                        TextSpan(
                          text: "Hari",
                          style: TextStyle(color: Color(0xFF8BC346)),
                        ),
                        TextSpan(text: " Ini"),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(child: buildStat("Completed", "15")),
                      const SizedBox(width: 10),
                      Expanded(child: buildStat("Pending", "6")),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // 🔹 TOTAL WEIGHT
                  buildCard(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text("Total Weight"),
                        Text("1,840 kg",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  // 🔥 AI PROCESSING STATUS
                  buildCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("AI Processing Status"),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: Colors.green[100],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text(
                                "Sinkronisasi",
                                style: TextStyle(fontSize: 12),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 10),

                        buildStatus("Voice Recording #45", true),
                        buildStatus("WhatsApp Message", true),
                        buildStatus("Voice Recording #35", true),
                        buildStatus("Voice Recording #67", false),
                      ],
                    ),
                  ),

                  const SizedBox(height: 80),
                ],
              ),
            )
          ],
        ),
      ),

      // 🔻 CUSTOM NAVBAR
      bottomNavigationBar: const CustomNavbar(currentIndex: 0),
    );
  }

  Widget buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 5),
        ],
      ),
      child: child,
    );
  }

  Widget buildStat(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 5),
        ],
      ),
      child: Column(
        children: [
          Text(title, style: const TextStyle(fontSize: 12)),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Color(0xFF8BC346),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildStatus(String text, bool done) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text, style: const TextStyle(fontSize: 12)),
          Icon(
            done ? Icons.check_circle : Icons.access_time,
            color: done ? Colors.green : Colors.orange,
            size: 18,
          )
        ],
      ),
    );
  }
}