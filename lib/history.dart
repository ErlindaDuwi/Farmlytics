import 'package:flutter/material.dart';
import 'custom_navbar.dart'; // ⬅️ TAMBAHAN

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  static const primaryColor = Color(0xFF8BC346);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // 🔰 HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        // 🔙 BUTTON BACK
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context); // kembali ke halaman sebelumnya
                          },
                          child: const Icon(
                            Icons.arrow_back,
                            size: 24,
                          ),
                        ),

                        const SizedBox(width: 10),

                        // 🔹 TITLE
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Transaction History",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Complete audit log of all records",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    // 🔹 IMAGE
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        "assets/sayuran.jpg",
                        width: 75,
                        height: 75,
                        fit: BoxFit.cover,
                      ),
                    )
                  ],
                ),
              const SizedBox(height: 15),

              // 🔍 SEARCH
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.search, size: 20),
                          SizedBox(width: 8),
                          Text("Search here...",
                              style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.filter_alt),
                  )
                ],
              ),

              const SizedBox(height: 15),

              // 🔹 SUMMARY
              Row(
                children: [
                  Expanded(child: buildSummary("Total Catatan", "5")),
                  const SizedBox(width: 10),
                  Expanded(
                    child: buildSummary("Total Berat", "4,700 kg"),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // 🔽 LIST
              Expanded(
                child: ListView(
                  children: [
                    buildItem(
                      title: "Cabai Merah",
                      date: "Apr 5, 2026",
                      area: "20 acres",
                      yield: "1,500 kg",
                      status: "Completed",
                      isVoice: true,
                      image: "assets/cabai.jpg",
                    ),
                    buildItem(
                      title: "Tomat",
                      date: "Apr 3, 2026",
                      area: "15 acres",
                      yield: "1,200 kg",
                      status: "In Progress",
                      isVoice: false,
                      image: "assets/tomat.jpeg",
                    ),
                    buildItem(
                      title: "Kentang",
                      date: "Apr 1, 2026",
                      area: "25 acres",
                      yield: "2,000 kg",
                      status: "Completed",
                      isVoice: false,
                      image: "assets/kentang.jpg",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // 🔻 PAKAI CUSTOM NAVBAR
      bottomNavigationBar: const CustomNavbar(currentIndex: 1),
    );
  }

  // 🔹 SUMMARY CARD
  Widget buildSummary(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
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
              color: primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 ITEM CARD
  Widget buildItem({
    required String title,
    required String date,
    required String area,
    required String yield,
    required String status,
    required bool isVoice,
    required String image,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6),
        ],
      ),
      child: Row(
        children: [
          // IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              image,
              width: 75,
              height: 75,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 75,
                  height: 75,
                  color: Colors.grey[300],
                  child: const Icon(Icons.image),
                );
              },
            ),
          ),

          const SizedBox(width: 12),

          // CONTENT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // TITLE + LABEL
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: isVoice
                            ? Colors.green[100]
                            : Colors.blue[100],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        isVoice ? "Voice" : "Manual",
                        style: TextStyle(
                          fontSize: 11,
                          color: isVoice
                              ? Colors.green
                              : Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  ],
                ),

                const SizedBox(height: 4),

                // DATE
                Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 12),
                    const SizedBox(width: 4),
                    Text(
                      date,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                // INFO
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    buildInfo("Area", area),
                    buildInfo("Yield", yield),
                    buildStatus(status),
                  ],
                ),

                const SizedBox(height: 8),

                // PROGRESS BAR
                Row(
                  children: List.generate(
                    5,
                    (index) => Expanded(
                      child: Container(
                        margin:
                            const EdgeInsets.symmetric(horizontal: 2),
                        height: 5,
                        decoration: BoxDecoration(
                          color: index < 4
                              ? primaryColor
                              : Colors.grey[300],
                          borderRadius:
                              BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget buildInfo(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style:
                const TextStyle(fontSize: 11, color: Colors.grey)),
        Text(value,
            style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 12)),
      ],
    );
  }

  Widget buildStatus(String status) {
    bool isDone = status == "Completed";

    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color:
            isDone ? Colors.green[100] : Colors.blue[100],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 10,
          color: isDone ? Colors.green : Colors.blue,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}