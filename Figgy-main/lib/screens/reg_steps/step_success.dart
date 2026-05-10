import 'package:flutter/material.dart';
import 'package:figgy_app/theme/registration_theme.dart';
import 'package:figgy_app/screens/reg_steps/reg_step_header.dart';

class StepSuccess extends StatelessWidget {
  final String name;
  final String platform;
  final String zone;
  final String plan;
  final VoidCallback onDashboard;

  const StepSuccess({
    super.key,
    required this.name,
    required this.platform,
    required this.zone,
    required this.plan,
    required this.onDashboard,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: Column(
        children: [
          RegStepHeader(
            title: 'DONE',
            currentStep: 6,
            totalSteps: 6,
            onBack: null,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  // Success icon
                  Center(
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFD1FAE5),
                      ),
                      child: const Icon(Icons.check_rounded,
                          color: Color(0xFF059669), size: 40),
                    ),
                  ),
                  const SizedBox(height: 24),

                  Center(
                    child: Column(
                      children: [
                        Text(
                          'You\'ve scored, ${name.isNotEmpty ? name.split(' ').first : 'Rahul'}!',
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Your Figgy protection is now active.',
                          style: TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Summary card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: Column(
                      children: [
                        _summaryRow('Name', name.isNotEmpty ? name : 'Rahul Sharma'),
                        const Divider(height: 24, color: Color(0xFFF3F4F6)),
                        _summaryRow('Platform', platform),
                        const Divider(height: 24, color: Color(0xFFF3F4F6)),
                        _summaryRow('Zone', zone),
                        const Divider(height: 24, color: Color(0xFFF3F4F6)),
                        _summaryRow('Plan', plan, highlight: true),
                        const Divider(height: 24, color: Color(0xFFF3F4F6)),
                        _summaryRow('Status', 'Active', isStatus: true),
                        const Divider(height: 24, color: Color(0xFFF3F4F6)),
                        _summaryRow('Coverage starts', 'Today'),
                        const Divider(height: 24, color: Color(0xFFF3F4F6)),
                        _summaryRow('Next renewal', '7 days from now'),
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
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: onDashboard,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1F2937),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: const Text('Go to dashboard',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.download_outlined,
                      size: 16, color: Color(0xFF6B7280)),
                  label: const Text('Download summary',
                      style: TextStyle(fontSize: 14, color: Color(0xFF6B7280))),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value,
      {bool highlight = false, bool isStatus = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: Color(0xFF6B7280))),
        if (isStatus)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFECFDF5),
              borderRadius: BorderRadius.circular(20)),
            child: Text(value,
                style: const TextStyle(
                    color: Color(0xFF059669),
                    fontSize: 11,
                    fontWeight: FontWeight.bold)),
          )
        else
          Text(value,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: highlight ? AppColors.brandPrimary : const Color(0xFF111827))),
      ],
    );
  }
}
