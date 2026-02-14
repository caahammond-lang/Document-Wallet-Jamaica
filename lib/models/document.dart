import 'package:flutter/material.dart';

enum DocumentType {
  driversLicense,
  registration,
  fitness,
  insurance,
}

class VehicleDocument {
  final String id;
  final DocumentType type;
  final String title;
  final String subtitle; // e.g., Licence Class or Vehicle Model
  final String documentNumber; // License #, Plate #, etc.
  final DateTime expiryDate;
  final DateTime issueDate;
  final Color primaryColor;

  const VehicleDocument({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.documentNumber,
    required this.expiryDate,
    required this.issueDate,
    this.primaryColor = Colors.grey,
  });

  bool get isExpired => DateTime.now().isAfter(expiryDate);
  bool get isExpiringSoon =>
      !isExpired && DateTime.now().difference(expiryDate).inDays.abs() < 30;
}
