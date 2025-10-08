import 'package:hive/hive.dart';

part 'sock_model.g.dart';

@HiveType(typeId: 0)
class Sock extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String? emoji;

  @HiveField(3)
  String? imagePath;

  @HiveField(4)
  bool isPaired;

  @HiveField(5)
  DateTime dateAdded;

  @HiveField(6)
  String? notes;

  @HiveField(7)
  int reunionCount;

  Sock({
    required this.id,
    required this.name,
    this.emoji,
    this.imagePath,
    this.isPaired = false,
    required this.dateAdded,
    this.notes,
    this.reunionCount = 0,
  });

  /// Toggle the paired status of the sock
  void togglePaired() {
    isPaired = !isPaired;
    if (isPaired) {
      reunionCount++;
    }
    save();
  }

  /// Get display name with emoji
  String get displayName {
    if (emoji != null && emoji!.isNotEmpty) {
      return '$emoji $name';
    }
    return name;
  }

  /// Get status emoji
  String get statusEmoji {
    return isPaired ? '✅' : '❌';
  }

  /// Get status text
  String get statusText {
    return isPaired ? 'Paired' : 'Missing';
  }

  /// Get days since added
  int get daysSinceAdded {
    return DateTime.now().difference(dateAdded).inDays;
  }

  /// Create a copy of this sock with updated fields
  Sock copyWith({
    String? id,
    String? name,
    String? emoji,
    String? imagePath,
    bool? isPaired,
    DateTime? dateAdded,
    String? notes,
    int? reunionCount,
  }) {
    return Sock(
      id: id ?? this.id,
      name: name ?? this.name,
      emoji: emoji ?? this.emoji,
      imagePath: imagePath ?? this.imagePath,
      isPaired: isPaired ?? this.isPaired,
      dateAdded: dateAdded ?? this.dateAdded,
      notes: notes ?? this.notes,
      reunionCount: reunionCount ?? this.reunionCount,
    );
  }

  @override
  String toString() {
    return 'Sock(id: $id, name: $name, isPaired: $isPaired, reunionCount: $reunionCount)';
  }
}
