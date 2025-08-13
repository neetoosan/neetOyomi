import 'package:hive/hive.dart';

class MangaModel extends HiveObject {
  final int id;
  final String title;
  final String? author;
  final String? description;
  final String? coverUrl;
  final String status;
  final List<String> genres;
  final DateTime? lastUpdated;
  final DateTime addedAt;
  final bool inLibrary;
  final int totalChapters;
  final int readChapters;

  MangaModel({
    required this.id,
    required this.title,
    this.author,
    this.description,
    this.coverUrl,
    this.status = 'Unknown',
    this.genres = const [],
    this.lastUpdated,
    required this.addedAt,
    this.inLibrary = false,
    this.totalChapters = 0,
    this.readChapters = 0,
  });

  MangaModel copyWith({
    int? id,
    String? title,
    String? author,
    String? description,
    String? coverUrl,
    String? status,
    List<String>? genres,
    DateTime? lastUpdated,
    DateTime? addedAt,
    bool? inLibrary,
    int? totalChapters,
    int? readChapters,
  }) {
    return MangaModel(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      description: description ?? this.description,
      coverUrl: coverUrl ?? this.coverUrl,
      status: status ?? this.status,
      genres: genres ?? this.genres,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      addedAt: addedAt ?? this.addedAt,
      inLibrary: inLibrary ?? this.inLibrary,
      totalChapters: totalChapters ?? this.totalChapters,
      readChapters: readChapters ?? this.readChapters,
    );
  }
}

class MangaModelAdapter extends TypeAdapter<MangaModel> {
  @override
  final int typeId = 1;

  @override
  MangaModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MangaModel(
      id: fields[0] as int,
      title: fields[1] as String,
      author: fields[2] as String?,
      description: fields[3] as String?,
      coverUrl: fields[4] as String?,
      status: fields[5] as String? ?? 'Unknown',
      genres: (fields[6] as List?)?.cast<String>() ?? [],
      lastUpdated: fields[7] as DateTime?,
      addedAt: fields[8] as DateTime,
      inLibrary: fields[9] as bool? ?? false,
      totalChapters: fields[10] as int? ?? 0,
      readChapters: fields[11] as int? ?? 0,
    );
  }

  @override
  void write(BinaryWriter writer, MangaModel obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.author)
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
      ..write(obj.totalChapters)
      ..writeByte(11)
      ..write(obj.readChapters);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MangaModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
