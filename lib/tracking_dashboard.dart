import 'package:flutter/material.dart';

class TrackingDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Alumni Tracer AI")),
      body: Column(
        children: [
          _buildSummaryCards(), // Widget untuk statistik (Teridentifikasi vs Belum)
          Expanded(
            child: ListView.builder(
              itemCount: 10, // Contoh data
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(child: Text("AR")),
                  title: Text("Muhammad Rizky"),
                  subtitle: Text("Status: Perlu Verifikasi Manual"),
                  trailing: Icon(Icons.warning, color: Colors.orange),
                  onTap: () => (context),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Trigger Langkah 3: Jalankan Job Scheduler
        },
        label: Text("Jalankan Pelacakan Baru"),
        icon: Icon(Icons.search),
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statusChip("Terdeteksi", Colors.green, "142"),
          _statusChip("Verifikasi", Colors.orange, "28"),
          _statusChip("Gagal", Colors.red, "12"),
        ],
      ),
    );
  }

  Widget _statusChip(String label, Color color, String count) {
    return Column(
      children: [
        Text(
          count,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(label),
      ],
    );
  }
}
