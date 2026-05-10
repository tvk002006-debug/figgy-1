import 'dart:async';
import 'package:flutter/material.dart';
import 'package:figgy_app/theme/registration_theme.dart';

class StepDataFetch extends StatefulWidget {
  final String platform;
  final VoidCallback onFetched;

  const StepDataFetch({super.key, required this.platform, required this.onFetched});

  @override
  State<StepDataFetch> createState() => _StepDataFetchState();
}

class _StepDataFetchState extends State<StepDataFetch> with SingleTickerProviderStateMixin {
  late final List<_FetchStep> _steps;
  int _activeIndex = 0;
  Timer? _timer;
  late final AnimationController _shimmerController;
  late final Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    _steps = [
      const _FetchStep(title: 'Identity verified', subtitle: 'Matching your Swiggy profile'),
      const _FetchStep(title: 'Earnings history fetched', subtitle: 'Reading your weekly payouts'),
      const _FetchStep(title: 'Calculating delivery zones...', subtitle: 'Finding your best operating area'),
      const _FetchStep(title: 'Running AI income model...', subtitle: 'Estimating your next earnings'),
    ];
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
    _shimmerAnimation = CurvedAnimation(
      parent: _shimmerController,
      curve: Curves.easeInOut,
    );
    _startAnimation();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _shimmerController.dispose();
    super.dispose();
  }

  void _startAnimation() {
    _timer = Timer.periodic(const Duration(milliseconds: 900), (timer) {
      if (_activeIndex < _steps.length - 1) {
        setState(() => _activeIndex++);
      } else {
        timer.cancel();
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) widget.onFetched();
        });
      }
    });
  }

  Widget _shimmerBar(double width) {
    return SizedBox(
      width: width,
      height: 10,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: AnimatedBuilder(
          animation: _shimmerAnimation,
          builder: (context, child) {
            final value = _shimmerAnimation.value;
            final left = (value - 0.4).clamp(0.0, 1.0);
            final right = (value + 0.4).clamp(0.0, 1.0);
            return ShaderMask(
              shaderCallback: (bounds) {
                return LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: const [
                    Color(0xFFE5E5EA),
                    Color(0xFFF2F2F7),
                    Color(0xFFE5E5EA),
                  ],
                  stops: [left, value, right],
                ).createShader(bounds);
              },
              blendMode: BlendMode.srcATop,
              child: Container(color: const Color(0xFFE5E5EA)),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppColors.brandPrimary,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Center(
                            child: Text('F',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 18)),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text('FIGGY',
                            style: TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 16,
                                letterSpacing: 0.5)),
                        const Spacer(),
                        const Icon(Icons.more_horiz, color: Color(0xFF374151)),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF3DB),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Color(0xFFFF6B2C),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Connecting to ${widget.platform}',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF92400E),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(32),
                        boxShadow: AppStyles.softShadow,
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                      child: Column(
                        children: [
                          Container(
                            width: 148,
                            height: 148,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Center(
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  SizedBox(
                                    width: 92,
                                    height: 92,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 5,
                                      valueColor:
                                          const AlwaysStoppedAnimation(Color(0xFFFF6B2C)),
                                      value: null,
                                    ),
                                  ),
                                  const Icon(Icons.delivery_dining_outlined,
                                      size: 38, color: Color(0xFFFF6B2C)),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 28),
                          const Text(
                            'Pulling your delivery data...',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF111827)),
                          ),
                          const SizedBox(height: 14),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF2F2F7),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 10,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(6),
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFFD1D1D6),
                                        Color(0xFFE5E5EA),
                                        Color(0xFFD1D1D6),
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                _shimmerBar(180),
                                const SizedBox(height: 8),
                                _shimmerBar(130),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'We are verifying your account details and building your earnings profile.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF6B7280),
                                height: 1.5),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFE5E5EA)),
                      ),
                      child: Column(
                        children: List.generate(_steps.length, (index) {
                          final step = _steps[index];
                          final isActive = index == _activeIndex;
                          final isDone = index < _activeIndex;
                          return Padding(
                            padding: EdgeInsets.only(bottom: index < _steps.length - 1 ? 16 : 0),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                              decoration: BoxDecoration(
                                color: isDone
                                    ? const Color(0xFFEAF3DE)
                                    : isActive
                                        ? const Color(0xFFFFF8F5)
                                        : const Color(0xFFF2F2F7),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: isDone
                                      ? const Color(0xFFD1E7C8)
                                      : isActive
                                          ? const Color(0xFFF5D0A7)
                                          : const Color(0xFFE5E5EA),
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      color: isDone ? const Color(0xFFEAF3DE) : const Color(0xFFF2F2F7),
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: isDone
                                            ? const Color(0xFFD1E7C8)
                                            : const Color(0xFFE5E5EA),
                                      ),
                                    ),
                                    child: Center(
                                      child: isDone
                                          ? const Icon(Icons.check, size: 16, color: Color(0xFF166534))
                                          : isActive
                                              ? const SizedBox(
                                                  width: 16,
                                                  height: 16,
                                                  child: CircularProgressIndicator(
                                                    strokeWidth: 2.2,
                                                    valueColor: AlwaysStoppedAnimation(Color(0xFFFF6B2C)),
                                                  ),
                                                )
                                              : Container(
                                                  width: 10,
                                                  height: 10,
                                                  decoration: BoxDecoration(
                                                    color: const Color(0xFF9CA3AF),
                                                    shape: BoxShape.circle,
                                                  ),
                                                ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(step.title,
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                              color: isDone
                                                  ? const Color(0xFF166534)
                                                  : isActive
                                                      ? const Color(0xFF92400E)
                                                      : const Color(0xFF6B7280),
                                            )),
                                        const SizedBox(height: 4),
                                        Text(step.subtitle,
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: isDone
                                                  ? const Color(0xFF4B5B44)
                                                  : isActive
                                                      ? const Color(0xFF92400E)
                                                      : const Color(0xFF9CA3AF),
                                            )),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          );
  }
}

class _FetchStep {
  final String title;
  final String subtitle;
  const _FetchStep({required this.title, required this.subtitle});
}
