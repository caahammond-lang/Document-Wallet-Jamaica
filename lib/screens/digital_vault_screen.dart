import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jamaican_motorist_vault/models/document.dart';
import 'package:jamaican_motorist_vault/theme/app_theme.dart';
import 'package:jamaican_motorist_vault/widgets/document_card.dart';

class DigitalVaultScreen extends StatefulWidget {
  const DigitalVaultScreen({super.key});

  @override
  State<DigitalVaultScreen> createState() => _DigitalVaultScreenState();
}

class _DigitalVaultScreenState extends State<DigitalVaultScreen> {
  // Mock Data
  final List<VehicleDocument> documents = [
    VehicleDocument(
      id: '1',
      type: DocumentType.driversLicense,
      title: 'Driver\'s License',
      subtitle: 'Private Motor Car',
      documentNumber: '987-654-321',
      expiryDate: DateTime.now().add(const Duration(days: 400)),
      issueDate: DateTime.now().subtract(const Duration(days: 365 * 4)),
    ),
    VehicleDocument(
      id: '2',
      type: DocumentType.registration,
      title: 'Vehicle Registration',
      subtitle: '2018 Honda Fit',
      documentNumber: 'AA-1234',
      expiryDate: DateTime.now().add(const Duration(days: 45)),
      issueDate: DateTime.now().subtract(const Duration(days: 320)),
    ),
    VehicleDocument(
      id: '3',
      type: DocumentType.fitness,
      title: 'Fitness Certificate',
      subtitle: 'Certificate of Fitness',
      documentNumber: 'FIT-2023-888',
      expiryDate: DateTime.now().add(const Duration(days: 15)), // Expiring soon
      issueDate: DateTime.now().subtract(const Duration(days: 340)),
    ),
    VehicleDocument(
      id: '4',
      type: DocumentType.insurance,
      title: 'Insurance',
      subtitle: 'Comprehensive Coverage',
      documentNumber: 'INS-555-999',
      expiryDate: DateTime.now().subtract(const Duration(days: 5)), // Expired
      issueDate: DateTime.now().subtract(const Duration(days: 370)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundBlack,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // App Bar Area
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'DIGITAL VAULT',
                        style: GoogleFonts.inter(
                          color: AppTheme.textGrey,
                          fontSize: 12,
                          letterSpacing: 2.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'My Documents',
                        style: GoogleFonts.inter(
                          color: AppTheme.textWhite,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.cardDarkGrey,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.1),
                      ),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.settings_outlined),
                      color: Colors.white,
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              
              // Document List
              Expanded(
                child: ListView.builder(
                  itemCount: documents.length,
                  itemBuilder: (context, index) {
                    final doc = documents[index];
                    return DocumentCard(
                      document: doc,
                      onTap: () {
                        // TODO: Show full screen detail view
                      },
                    )
                    .animate()
                    .fadeIn(duration: 400.ms, delay: (100 * index).ms)
                    .slideY(begin: 0.1, end: 0);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppTheme.textWhite,
        foregroundColor: Colors.black,
        child: const Icon(Icons.add),
      ),
    );
  }
}
