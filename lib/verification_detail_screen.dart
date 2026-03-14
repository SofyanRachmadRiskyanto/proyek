class VerificationDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Verifikasi Identitas")),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionHeader("Profil Target (Master Data)"),
            _buildProfileTarget(), // Nama: M. Rizky, Prodi: Informatika, Lulus: 2020

            _sectionHeader("Hasil Temuan AI (Confidence: 85%)"),
            _buildEvidenceCard(
              source: "Google Scholar",
              title: "Analisis Algoritma - Muhammad Rizky (UMM)",
              snippet:
                  "Publikasi tahun 2022, berafiliasi dengan Universitas Muhammadiyah Malang...",
              isMatched: true,
            ),
            _buildEvidenceCard(
              source: "LinkedIn / Web",
              title: "Software Engineer at TechCorp",
              snippet: "M. Rizky, berbasis di Malang. Lulusan Informatika...",
              isMatched: true,
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                      onPressed: () {},
                      child: Text("Konfirmasi Identitas"),
                    ),
                  ),
                  SizedBox(width: 10),
                  OutlinedButton(
                    onPressed: () {},
                    child: Text("Bukan Orang Ini"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEvidenceCard({
    required String source,
    required String title,
    required String snippet,
    bool isMatched = false,
  }) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Sumber: $source",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(snippet),
          ],
        ),
        trailing: isMatched
            ? Icon(Icons.check_circle, color: Colors.green)
            : null,
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Text(
        title,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}
