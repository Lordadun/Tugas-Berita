class Article {
  final String judul;
  final String? deskripsi;
  final String? linkGambar;
  final String? sumber;
  final String? url;

  Article({
    required this.judul,
    this.deskripsi,
    this.linkGambar,
    this.sumber,
    this.url,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      judul: (json['title'] ?? 'Tanpa Judul') as String,
      deskripsi: json['description'] as String?,
      linkGambar: json['image_url'] as String?, // beda key
      sumber: json['source_id'] as String?, // beda key
      url: json['link'] as String?, // beda key
    );
  }
}