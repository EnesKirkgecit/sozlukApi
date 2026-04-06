class Kelime {
  int? id;
  String ad;
  String anlam;
  String cumle;

  Kelime({this.id, required this.ad, required this.anlam, required this.cumle});

  factory Kelime.fromJson(Map<String, dynamic> json) {
    return Kelime(
      id: json['id'],
      ad: json['ad'],
      anlam: json['anlam'],
      cumle: json['cumle'],
    );
  }
}