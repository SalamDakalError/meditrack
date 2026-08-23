import 'package:equatable/equatable.dart';

class Survey extends Equatable {
  final String? id;
  final int rating; // 1-5 Likert scale
  final String? comments;
  final DateTime createdAt;
  final String barangay;

  const Survey({
    this.id,
    required this.rating,
    this.comments,
    required this.createdAt,
    required this.barangay,
  });

  @override
  List<Object?> get props => <Object?>[id, rating, comments, createdAt, barangay];
}
