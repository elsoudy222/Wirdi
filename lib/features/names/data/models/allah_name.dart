import 'package:equatable/equatable.dart';

/// اسم من أسماء الله الحسنى مع معناه المختصر (M3).
class AllahName extends Equatable {
  const AllahName({
    required this.number,
    required this.name,
    required this.meaning,
  });

  final int number;
  final String name;
  final String meaning;

  factory AllahName.fromJson(Map<String, dynamic> json) {
    return AllahName(
      number: json['number'] as int,
      name: json['name'] as String,
      meaning: json['meaning'] as String,
    );
  }

  @override
  List<Object?> get props => [number, name, meaning];
}
