enum TrackingStatus {
  belumDilacak,
  teridentifikasi,
  perluVerifikasi,
  belumDitemukan,
}

class AlumniResult {
  final String id;
  final String fullName;
  final String nim;
  final TrackingStatus status;
  final double confidenceScore; // Dari langkah 7
  final List<Evidence> evidences; // Dari langkah 10
  final Map<String, dynamic> latestActivity; // Jabatan/Instansi terbaru

  AlumniResult({
    required this.id,
    required this.fullName,
    required this.nim,
    required this.status,
    this.confidenceScore = 0.0,
    this.evidences = const [],
    this.latestActivity = const {},
  });
}

class Evidence {
  final String source; // Scholar, ORCID, LinkedIn, dll
  final String title;
  final String url;
  final String snippet;
  final String dateFound;

  Evidence({
    required this.source,
    required this.title,
    required this.url,
    required this.snippet,
    required this.dateFound,
  });
}
