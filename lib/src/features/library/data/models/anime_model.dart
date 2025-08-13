import 'package:hive/hive.dart';

class AnimeModel extends HiveObject {
  final int id;
  final String title;
  final String? studio;
  final String? description;
  final String? coverUrl;
  final String status;
  final List<String> genres;
  final DateTime? lastUpdated;
  final DateTime addedAt;
  final bool inLibrary;
  final int totalEpisodes;
  final int watchedEpisodes;

  AnimeModel({
    required this.id,
    required this.title,
    this.studio,
    this.description,
    this.coverUrl,
    this.status = 'Unknown',
    this.genres = const [],
    this.lastUpdated,
    required this.addedAt,
    this.inLibrary = false,
    this.totalEpisodes = 0,
    this.watchedEpisodes = 0,
  });

  AnimeModel copyWith({
    int? id,
    String? title,
    String? studio,
    String? description,
    String? coverUrl,
    String? status,
    List<String>? genres,
    DateTime? lastUpdated,
    DateTime? addedAt,
    bool? inLibrary,
    int? totalEpisodes,
    int? watchedEpisodes,
  }) {
    return AnimeModel(
      id: id ?? this.id,
      title: title ?? this.title,
      studio: studio ?? this.studio,
      description: description ?? this.description,
      coverUrl: coverUrl ?? this.coverUrl,
      status: status ?? this.status,
      genres: genres ?? this.genres,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      addedAt: addedAt ?? this.addedAt,
      inLibrary: inLibrary ?? this.inLibrary,
      totalEpisodes: totalEpisodes ?? this.totalEpisodes,
      watchedEpisodes: watchedEpisodes ?? this.watchedEpisodes,
    );
  }
}

class AnimeModelAdapter extends TypeAdapter<AnimeModel> {
  @override
  final int typeId = 2;

  @override
  AnimeModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AnimeModel(
      id: fields[0] as int,
      title: fields[1] as String,
      studio: fields[2] as String?,
      description: fields[3] as String?,
      coverUrl: fields[4] as String?,
      status: fields[5] as String? ?? 'Unknown',
      genres: (fields[6] as List?)?.cast<String>() ?? [],
      lastUpdated: fields[7] as DateTime?,
      addedAt: fields[8] as DateTime,
      inLibrary: fields[9] as bool? ?? false,
      totalEpisodes: fields[10] as int? ?? 0,
      watchedEpisodes: fields[11] as int? ?? 0,
    );
  }

  @override
  void write(BinaryWriter writer, AnimeModel obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.studio)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.coverUrl)
      ..writeByte(5)
      ..write(obj.status)
      ..writeByte(6)
      ..write(obj.genres)
      ..writeByte(7)
      ..write(obj.lastUpdated)
      ..writeByte(8)
      ..write(obj.addedAt)
      ..writeByte(9)
      ..write(obj.inLibrary)
      ..writeByte(10)
      ..write(obj.totalEpisodes)
      ..writeByte(11)
      ..write(obj.watchedEpisodes);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AnimeModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
