import 'package:latres_1/models/release_model.dart';

class Amiibo {
  final String id;
  final String name;
  final String image;
  final String gameSeries;
  final String amiiboSeries;
  final String type;
  final String character;
  final Release release;

  Amiibo({
    required this.id,
    required this.name,
    required this.image,
    required this.gameSeries,
    required this.amiiboSeries,
    required this.type,
    required this.character,
    required this.release,
  });

  factory Amiibo.fromJson(Map<String, dynamic> json) {
    return Amiibo(
      id: json['tail'] != null
          ? '${json['head']}-${json['tail']}'
          : json['head'],
      name: json['name'] ?? 'Unknown',
      image: json['image'] ?? '',
      gameSeries: json['gameSeries'] ?? 'Unknown',
      amiiboSeries: json['amiiboSeries'] ?? 'Unknown',
      type: json['type'] ?? 'Unknown',
      character: json['character'] ?? 'Unknown',
      release: Release.fromJson(json['release'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'gameSeries': gameSeries,
      'amiiboSeries': amiiboSeries,
      'type': type,
      'character': character,
      'release': release.toJson(),
    };
  }
}
