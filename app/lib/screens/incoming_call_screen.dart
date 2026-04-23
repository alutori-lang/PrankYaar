import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:vibration/vibration.dart';
import '../models/prank.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class IncomingCallScreen extends StatefulWidget {
  final String prankId;
  final String callerName;
  final String callerNumber;
  final int delaySeconds;

  const IncomingCallScreen({
    super.key,
    required this.prankId,
    required this.callerName,
    required this.callerNumber,
    required this.delaySeconds,
  });

  @override
  State<IncomingCallScreen> createState() => _IncomingCallScreenState();
}

class _IncomingCallScreenState extends State<IncomingCallScreen>
    with TickerProviderStateMixin {
  late AnimationController _ringController;
  late AnimationController _shakeController;
  Timer? _delayTimer;
  Timer? _vibrationTimer;
  bool _callStarted = false;
  int _countdown = 0;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    _ringController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();

    _countdown = widget.delaySeconds;
    if (widget.delaySeconds > 0) {
      _startCountdown();
    } else {
      _startRinging();
    }
  }

  void _startCountdown() {
    _delayTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() => _countdown--);
      if (_countdown <= 0) {
        timer.cancel();
        _startRinging();
      }
    });
  }

  Future<void> _startRinging() async {
    if (!mounted) return;
    setState(() => _callStarted = true);

    try {
      final hasVibrator = await Vibration.hasVibrator();
      if (hasVibrator == true) {
        _vibrationTimer =
            Timer.periodic(const Duration(seconds: 2), (_) {
          Vibration.vibrate(duration: 800, amplitude: 255);
        });
      }
    } catch (_) {}
  }

  @override
  void dispose() {
    _ringController.dispose();
    _shakeController.dispose();
    _delayTimer?.cancel();
    _vibrationTimer?.cancel();
    Vibration.cancel();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final prank = PranksData.byId(widget.prankId);
    if (prank == null) {
      return Scaffold(
        body: Center(child: Text('Prank not found', style: AppTheme.inter())),
      );
    }

    if (!_callStarted) {
      return _buildCountdownScreen();
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A1A1A), Colors.black],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  const SizedBox(height: 60),
                  Text(
                    'INCOMING CALL',
                    style: AppTheme.inter(
                      size: 13,
                      weight: FontWeight.w600,
                      color: AppColors.textSecondary,
                      letterSpacing: 3,
                    ),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: 240,
                    height: 240,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        _buildRing(0),
                        _buildRing(0.5),
                        Container(
                          width: 140,
                          height: 140,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFF3A2E2E), Color(0xFF5A3A2A)],
                            ),
                          ),
                          child: const Center(
                            child: Text('👨‍🦳', style: TextStyle(fontSize: 80)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    widget.callerName,
                    style: AppTheme.poppins(
                      size: 36,
                      weight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.callerNumber,
                    style: AppTheme.inter(
                      size: 18,
                      color: Colors.white.withValues(alpha: 0.75),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Mobile · Pakistan',
                    style: AppTheme.inter(
                      size: 13,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _BouncingDot(delay: 0),
                      _BouncingDot(delay: 0.2),
                      _BouncingDot(delay: 0.4),
                      const SizedBox(width: 12),
                      Text(
                        'RINGING',
                        style: AppTheme.inter(
                          size: 13,
                          color: AppColors.textSecondary,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(width: 12),
                      _BouncingDot(delay: 0.6),
                      _BouncingDot(delay: 0.8),
                      _BouncingDot(delay: 1.0),
                    ],
                  ),
                ],
              ),
              Positioned(
                bottom: 40,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _CallActionButton(
                          color: AppColors.danger,
                          icon: Icons.close_rounded,
                          label: 'Decline',
                          shakeLeft: true,
                          controller: _shakeController,
                          onTap: () => context.pop(),
                        ),
                        _CallActionButton(
                          color: AppColors.success,
                          icon: Icons.phone_rounded,
                          label: 'Accept',
                          shakeLeft: false,
                          controller: _shakeController,
                          onTap: () {
                            Vibration.cancel();
                            context.pushReplacement(
                              '/active_call/${prank.id}?name=${Uri.encodeComponent(widget.callerName)}&number=${Uri.encodeComponent(widget.callerNumber)}',
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'swipe up for more options',
                      style: AppTheme.inter(
                        size: 11,
                        color: AppColors.textMuted,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCountdownScreen() {
    return Scaffold(
      backgroundColor: AppColors.bgBase,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'GET READY',
                style: AppTheme.poppins(
                  size: 14,
                  weight: FontWeight.w700,
                  color: AppColors.textSecondary,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 40),
              ShaderMask(
                shaderCallback: (bounds) =>
                    AppColors.primaryGradient.createShader(bounds),
                child: Text(
                  _countdown.toString(),
                  style: AppTheme.poppins(
                    size: 180,
                    weight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Text(
                'Hand the phone to your friend!',
                style: AppTheme.inter(
                  size: 16,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 60),
              TextButton(
                onPressed: () => context.pop(),
                child: Text(
                  'Cancel',
                  style: AppTheme.inter(
                    size: 14,
                    color: AppColors.textMuted,
                    weight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRing(double delayFraction) {
    return AnimatedBuilder(
      animation: _ringController,
      builder: (context, _) {
        final t = (_ringController.value + delayFraction) % 1.0;
        final scale = 0.9 + t * 0.4;
        final opacity = (1.0 - t) * 0.6;
        return Transform.scale(
          scale: scale,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: opacity.clamp(0, 0.6)),
                width: 2,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _BouncingDot extends StatefulWidget {
  final double delay;
  const _BouncingDot({required this.delay});

  @override
  State<_BouncingDot> createState() => _BouncingDotState();
}

class _BouncingDotState extends State<_BouncingDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        final t = (_ctrl.value + widget.delay) % 1.0;
        final bounce = t < 0.4 ? (1 - (t / 0.4 - 0.5).abs() * 2) : 0.0;
        return Transform.translate(
          offset: Offset(0, -4 * bounce),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 1),
            child: Text(
              '♪',
              style: TextStyle(
                color: Colors.white
                    .withValues(alpha: 0.4 + 0.6 * bounce.toDouble()),
                fontSize: 14,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CallActionButton extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String label;
  final bool shakeLeft;
  final AnimationController controller;
  final VoidCallback onTap;

  const _CallActionButton({
    required this.color,
    required this.icon,
    required this.label,
    required this.shakeLeft,
    required this.controller,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: controller,
          builder: (_, child) {
            final t = controller.value;
            final offset = math.sin(t * 2 * math.pi) * 4;
            final rotation = math.sin(t * 2 * math.pi) * 0.14;
            return Transform.translate(
              offset: Offset(shakeLeft ? -offset : offset, 0),
              child: Transform.rotate(
                angle: shakeLeft ? -rotation : rotation,
                child: child,
              ),
            );
          },
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              width: 74,
              height: 74,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.4),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 32),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          label,
          style: AppTheme.inter(
            size: 12,
            weight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}

