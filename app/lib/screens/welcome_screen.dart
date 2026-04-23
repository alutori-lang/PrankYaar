import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  Future<void> _selectLanguage(BuildContext context, String lang) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', lang);
    if (context.mounted) {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.4),
            radius: 0.9,
            colors: [
              Color(0x2EFF4500),
              Color(0xFF0A0A0A),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
            child: Column(
              children: [
                const SizedBox(height: 40),
                Transform.rotate(
                  angle: -0.14,
                  child: Container(
                    width: 110,
                    height: 110,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.4),
                          blurRadius: 40,
                          offset: const Offset(0, 20),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text('📞', style: TextStyle(fontSize: 52)),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [Colors.white, Color(0xFFFFAB8A)],
                  ).createShader(bounds),
                  child: Text(
                    'PRANK YAAR',
                    style: AppTheme.poppins(
                      size: 40,
                      weight: FontWeight.w900,
                      letterSpacing: -1,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Shararti calls • دوستوں کے ساتھ',
                  style: AppTheme.inter(
                    size: 15,
                    color: AppColors.textSecondary,
                    weight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                _LanguageButton(
                  onTap: () => _selectLanguage(context, 'pa'),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text('ਪੰਜਾਬੀ', style: AppTheme.gurmukhi(size: 24)),
                          const SizedBox(width: 12),
                          Text(
                            'Punjabi',
                            style: AppTheme.inter(
                              size: 13,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                      const Text('›',
                          style: TextStyle(
                              color: AppColors.primary, fontSize: 20)),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                _LanguageButton(
                  onTap: () => _selectLanguage(context, 'ur'),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text('اردو', style: AppTheme.nastaliq(size: 26)),
                          const SizedBox(width: 12),
                          Text(
                            'Urdu',
                            style: AppTheme.inter(
                              size: 13,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                      const Text('›',
                          style: TextStyle(
                              color: AppColors.primary, fontSize: 20)),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                _LanguageButton(
                  onTap: () => _selectLanguage(context, 'en'),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'English',
                        style: AppTheme.poppins(size: 18),
                      ),
                      const Text('›',
                          style: TextStyle(
                              color: AppColors.primary, fontSize: 20)),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'By continuing you agree to prank responsibly 😈',
                  style: AppTheme.inter(
                    size: 11,
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LanguageButton extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;
  const _LanguageButton({required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: child,
        ),
      ),
    );
  }
}
