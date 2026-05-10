import 'package:flutter/material.dart';
import 'package:figgy_app/theme/registration_theme.dart';
import 'package:figgy_app/screens/reg_steps/reg_step_header.dart';

class StepKyc extends StatefulWidget {
  final VoidCallback onContinue;
  const StepKyc({super.key, required this.onContinue});
  @override
  State<StepKyc> createState() => _StepKycState();
}

class _StepKycState extends State<StepKyc> {
  final Map<String, String> _docStatus = {
    'Aadhaar Card': 'uploaded',
    'PAN Card': 'pending',
    'Bank Statement': 'uploaded',
    'Driving Licence': 'pending',
  };

  final Map<String, IconData> _docIcons = {
    'Aadhaar Card': Icons.credit_card_rounded,
    'PAN Card': Icons.badge_outlined,
    'Bank Statement': Icons.account_balance_outlined,
    'Driving Licence': Icons.directions_car_outlined,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: Column(
        children: [
          RegStepHeader(
            title: 'WORKER REGISTRATION (3/6)',
            currentStep: 3,
            totalSteps: 6,
            onBack: () => Navigator.of(context).pop(),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('KYC Documents',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  const Text(
                    'Your documents help Figgy verify and protect your identity.',
                    style: TextStyle(fontSize: 14, color: Color(0xFF6B7280), height: 1.5),
                  ),
                  const SizedBox(height: 24),

                  // Document cards 2x2 grid
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.2,
                    children: _docStatus.entries
                        .map((e) => _docCard(e.key, e.value))
                        .toList(),
                  ),
                  const SizedBox(height: 24),

                  // Info note
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFECFDF5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFD1FAE5)),
                    ),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.shield_outlined, color: Color(0xFF10B981), size: 20),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'All uploaded documents are encrypted and stored securely. They will never be shared without your consent.',
                            style: TextStyle(
                                fontSize: 12, color: Color(0xFF065F46), height: 1.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Footer
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: widget.onContinue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1F2937),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Continue to verification',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w700)),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _docCard(String name, String status) {
    final bool isUploaded = status == 'uploaded';
    return GestureDetector(
      onTap: () => setState(() =>
          _docStatus[name] = isUploaded ? 'pending' : 'uploaded'),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: isUploaded ? AppColors.brandPrimary : const Color(0xFFE5E7EB),
              width: isUploaded ? 2 : 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(_docIcons[name],
                      color: isUploaded ? AppColors.brandPrimary : const Color(0xFF9CA3AF),
                      size: 24),
                  if (isUploaded)
                    const Icon(Icons.check_circle, color: Color(0xFF10B981), size: 18),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: const TextStyle(
                          fontWeight: FontWeight.w800, fontSize: 13)),
                  const SizedBox(height: 4),
                  Text(isUploaded ? 'Uploaded' : 'Tap to upload',
                      style: TextStyle(
                          fontSize: 10,
                          color: isUploaded ? const Color(0xFF10B981) : const Color(0xFF9CA3AF),
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ]),
      ),
    );
  }
}
