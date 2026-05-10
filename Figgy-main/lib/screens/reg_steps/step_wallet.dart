import 'package:flutter/material.dart';

class StepWallet extends StatelessWidget {
  final String name;
  final String phone;
  final VoidCallback onConfirm;

  const StepWallet({
    super.key,
    required this.name,
    required this.phone,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 15),
                            blurRadius: 12,
                            offset: const Offset(0, 3),
                          )
                        ],
                      ),
                      child: const Icon(Icons.arrow_back_ios_new, size: 18, color: Color(0xFF374151)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Text(
                      'Verification status',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFF111827)),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 10),
                            blurRadius: 16,
                            offset: const Offset(0, 8),
                          )
                        ],
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0F172A),
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1D4ED8),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(Icons.account_box_outlined, color: Colors.white, size: 20),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: const [
                                      Text('Aadhaar card',
                                          style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w800)),
                                      SizedBox(height: 2),
                                      Text('Unique Identification Authority of India',
                                          style: TextStyle(color: Color(0xFFCBD5E1), fontSize: 12)),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE0F2FE),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Text('UIDAI verified',
                                      style: TextStyle(color: Color(0xFF0369A1), fontSize: 12, fontWeight: FontWeight.w700)),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(name.isNotEmpty ? name : 'Ravi Kumar',
                                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF0F172A))),
                                const SizedBox(height: 6),
                                Text('XXXX XXXX 4821',
                                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, letterSpacing: 1.8)),
                                const SizedBox(height: 16),
                                Row(
                                  children: const [
                                    Expanded(
                                      child: _VerificationField(
                                        label: 'DATE OF BIRTH',
                                        value: '12 Mar 1995',
                                      ),
                                    ),
                                    SizedBox(width: 12),
                                    Expanded(
                                      child: _VerificationField(
                                        label: 'GENDER',
                                        value: 'Male',
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: const [
                                    Expanded(
                                      child: _VerificationField(
                                        label: 'STATE',
                                        value: 'Tamil Nadu',
                                      ),
                                    ),
                                    SizedBox(width: 12),
                                    Expanded(child: SizedBox()),
                                  ],
                                ),
                                const SizedBox(height: 18),
                                const Divider(color: Color(0xFFF1F5F9)),
                                const SizedBox(height: 16),
                                Row(
                                  children: const [
                                    Icon(Icons.check_circle, color: Color(0xFF166534), size: 18),
                                    SizedBox(width: 8),
                                    Text('Identity confirmed',
                                        style: TextStyle(color: Color(0xFF0F766E), fontWeight: FontWeight.w700)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 10),
                            blurRadius: 16,
                            offset: const Offset(0, 8),
                          )
                        ],
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0F172A),
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF59E0B),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(Icons.account_balance, color: Colors.white, size: 20),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: const [
                                      Text('State Bank of India',
                                          style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w800)),
                                      SizedBox(height: 2),
                                      Text('Savings account',
                                          style: TextStyle(color: Color(0xFFCBD5E1), fontSize: 12)),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEAB308),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('XXXX XXXX XXXX 7234',
                                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: 1.8)),
                                const SizedBox(height: 16),
                                Row(
                                  children: const [
                                    Expanded(
                                      child: _VerificationField(
                                        label: 'ACCOUNT HOLDER',
                                        value: 'Ravi Kumar',
                                      ),
                                    ),
                                    SizedBox(width: 12),
                                    Expanded(
                                      child: _VerificationField(
                                        label: 'IFSC',
                                        value: 'SBIN004821',
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: const [
                                    Expanded(
                                      child: _VerificationField(
                                        label: 'PAYOUT MODE',
                                        value: 'UPI / NEFT',
                                      ),
                                    ),
                                    SizedBox(width: 12),
                                    Expanded(child: SizedBox()),
                                  ],
                                ),
                                const SizedBox(height: 18),
                                const Divider(color: Color(0xFFF1F5F9)),
                                const SizedBox(height: 16),
                                Row(
                                  children: const [
                                    Icon(Icons.check_circle, color: Color(0xFF166534), size: 18),
                                    SizedBox(width: 8),
                                    Text('Account active',
                                        style: TextStyle(color: Color(0xFF0F766E), fontWeight: FontWeight.w700)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: onConfirm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF111827),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Confirm & proceed',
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
      ),
    );
  }

}

class _VerificationField extends StatelessWidget {
  final String label;
  final String value;

  const _VerificationField({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 10, color: Color(0xFF64748B), fontWeight: FontWeight.w700, letterSpacing: 0.8)),
          const SizedBox(height: 6),
          Text(value,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Color(0xFF0F172A))),
        ],
      ),
    );
  }
}
