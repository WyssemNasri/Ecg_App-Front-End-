import 'dart:typed_data';

class ECGHistory {
  final int? id;
  final Uint8List imageBytes; // BLOB
  final double prediction;
  final DateTime date;

  ECGHistory({
    this.id,
    required this.imageBytes,
    required this.prediction,
    required this.date,
  });
}
