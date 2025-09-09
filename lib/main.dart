import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const PetApp());
}

class PetApp extends StatelessWidget {
  const PetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Daftar Hewan Peliharaan',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        textTheme: GoogleFonts.poppinsTextTheme(), // ✅ Font custom
      ),
      home: const PetListPage(),
    );
  }
}

class Pet {
  final String name;
  final String type;
  final String image;
  final String characteristic;
  final String careTips;

  Pet({
    required this.name,
    required this.type,
    required this.image,
    required this.characteristic,
    required this.careTips,
  });
}

class PetListPage extends StatefulWidget {
  const PetListPage({super.key});

  @override
  State<PetListPage> createState() => _PetListPageState();
}

class _PetListPageState extends State<PetListPage> {
  final List<Pet> pets = [
    Pet(
      name: "Kitty",
      type: "Kucing",
      image: "assets/images/cat.jpg",
      characteristic: "Manja, suka dielus, dan penyayang.",
      careTips: "Beri makan 2 kali sehari, sediakan pasir untuk buang air.",
    ),
    Pet(
      name: "Buddy",
      type: "Anjing",
      image: "assets/images/dog.jpg",
      characteristic: "Setia, aktif, dan suka bermain.",
      careTips: "Ajak jalan-jalan setiap hari, beri vaksin rutin.",
    ),
    Pet(
      name: "Snowy",
      type: "Kelinci",
      image: "assets/images/rabbit.jpg",
      characteristic: "Lembut, tenang, suka wortel.",
      careTips: "Bersihkan kandang, beri sayuran segar.",
    ),
    Pet(
      name: "Chirpy",
      type: "Burung",
      image: "assets/images/bird.jpg",
      characteristic: "Ceria, suka berkicau di pagi hari.",
      careTips: "Beri biji-bijian, jemur di bawah matahari pagi.",
    ),
    Pet(
      name: "Goldie",
      type: "Ikan Mas",
      image: "assets/images/fish.jpg",
      characteristic: "Tenang, cantik dilihat di akuarium.",
      careTips: "Ganti air akuarium seminggu sekali, beri pakan ikan.",
    ),
  ];

  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final filteredPets = pets
        .where((pet) =>
            pet.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
            pet.type.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: Colors.pink.shade50, // 🌸 BG Pink Soft
      appBar: AppBar(
        title: const Text("Daftar Hewan Peliharaan"),
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          // 🔍 Search Bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Cari hewan...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white, // biar kontras dengan pink
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),

          // 📋 List Hewan
          Expanded(
            child: ListView.builder(
              itemCount: filteredPets.length,
              itemBuilder: (context, index) {
                final pet = filteredPets[index];
                return Card(
                  elevation: 4,
                  color: Colors.white, // kartu putih biar elegan
                  margin: const EdgeInsets.symmetric(
                      vertical: 8.0, horizontal: 12.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: Image.asset(
                        pet.image,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      pet.name,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    subtitle: Text(
                      pet.type,
                      style: GoogleFonts.poppins(fontSize: 14),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PetDetailPage(pet: pet),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class PetDetailPage extends StatelessWidget {
  final Pet pet;

  const PetDetailPage({super.key, required this.pet});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50, // 🌸 Pink Soft di halaman detail
      appBar: AppBar(
        title: Text(pet.name, style: GoogleFonts.poppins()),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🖼️ Foto Hewan
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  pet.image,
                  height: 220,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 📋 Tabel Informasi
            Table(
              columnWidths: const {
                0: IntrinsicColumnWidth(),
                1: FlexColumnWidth(),
              },
              border: TableBorder.all(color: Colors.teal.shade100, width: 1),
              children: [
                _buildTableRow("Nama", pet.name),
                _buildTableRow("Jenis", pet.type),
                _buildTableRow("Karakteristik", pet.characteristic),
                _buildTableRow("Tips Perawatan", pet.careTips),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Helper untuk bikin baris tabel
  TableRow _buildTableRow(String title, String value) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.teal.shade700,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey.shade800,
            ),
          ),
        ),
      ],
    );
  }
}
