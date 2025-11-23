class Release {
  final String au;
  final String eu;
  final String jp;
  final String na;

  Release({
    required this.au,
    required this.eu,
    required this.jp,
    required this.na,
  });

  factory Release.fromJson(Map<String, dynamic> json) {
    return Release(
      au: json['au'] ?? 'N/A',
      eu: json['eu'] ?? 'N/A',
      jp: json['jp'] ?? 'N/A',
      na: json['na'] ?? 'N/A',
    );
  }

  Map<String, dynamic> toJson() {
    return {'au': au, 'eu': eu, 'jp': jp, 'na': na};
  }
}
