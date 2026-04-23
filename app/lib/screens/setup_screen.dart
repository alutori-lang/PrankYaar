import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/prank.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class SetupScreen extends StatefulWidget {
  final String prankId;
  const SetupScreen({super.key, required this.prankId});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final _nameController = TextEditingController(text: 'Abbu ji');
  final _numberController =
      TextEditingController(text: '+92 300 1234567');

  int _selectedDelay = 10;
  final _delayOptions = const [
    (0, 'Now (instant)'),
    (10, '10 seconds'),
    (30, '30 seconds'),
    (60, '1 minute'),
    (300, '5 minutes'),
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _numberController.dispose();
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

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Row(
                children: [
                  Material(
                    color: AppColors.bgSurface,
                    shape: const CircleBorder(),
                    child: InkWell(
                      onTap: () => context.pop(),
                      customBorder: const CircleBorder(),
                      child: const SizedBox(
                        width: 40,
                        height: 40,
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    'SETUP PRANK',
                    style: AppTheme.poppins(
                      size: 16,
                      weight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  Text(
                    'Who are you\npranking?',
                    style: AppTheme.poppins(
                      size: 24,
                      weight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 28),
                  _InputGroup(
                    label: 'CALLER NAME',
                    child: _InputField(
                      icon: '👤',
                      controller: _nameController,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _InputGroup(
                    label: 'CALLER NUMBER (OPTIONAL)',
                    child: _InputField(
                      icon: '📞',
                      controller: _numberController,
                      keyboardType: TextInputType.phone,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    height: 1,
                    color: AppColors.border,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'DELAY BEFORE CALL',
                    style: AppTheme.inter(
                      size: 11,
                      weight: FontWeight.w700,
                      color: AppColors.textSecondary,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ..._delayOptions.map(
                    (opt) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _RadioItem(
                        label: opt.$2,
                        selected: _selectedDelay == opt.$1,
                        onTap: () => setState(() => _selectedDelay = opt.$1),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: AppColors.accentGold.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(10),
                      border: const Border(
                        left: BorderSide(
                          color: AppColors.accentGold,
                          width: 3,
                        ),
                      ),
                    ),
                    child: RichText(
                      text: TextSpan(
                        style: AppTheme.inter(
                          size: 13,
                          color: const Color(0xFFE8D068),
                          weight: FontWeight.w400,
                        ).copyWith(height: 1.5),
                        children: const [
                          TextSpan(text: '💡 '),
                          TextSpan(
                            text: 'Tip: ',
                            style: TextStyle(
                              color: AppColors.accentGold,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          TextSpan(
                              text:
                                  'Pick 30 sec, hand the phone to your friend, then watch the chaos!'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  GestureDetector(
                    onTap: () {
                      context.push(
                        '/call/${prank.id}?name=${Uri.encodeComponent(_nameController.text)}&number=${Uri.encodeComponent(_numberController.text)}&delay=$_selectedDelay',
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.4),
                            blurRadius: 30,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('🎬', style: TextStyle(fontSize: 20)),
                          const SizedBox(width: 10),
                          Text(
                            'START PRANK',
                            style: AppTheme.poppins(
                              size: 16,
                              weight: FontWeight.w800,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InputGroup extends StatelessWidget {
  final String label;
  final Widget child;
  const _InputGroup({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTheme.inter(
            size: 11,
            weight: FontWeight.w700,
            color: AppColors.textSecondary,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}

class _InputField extends StatelessWidget {
  final String icon;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  const _InputField({
    required this.icon,
    required this.controller,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.bgSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: keyboardType,
              style: AppTheme.inter(size: 15),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RadioItem extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _RadioItem({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected
          ? AppColors.primary.withValues(alpha: 0.08)
          : AppColors.bgSurface,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? AppColors.primary : Colors.transparent,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected ? AppColors.primary : AppColors.textMuted,
                    width: 2,
                  ),
                ),
                child: selected
                    ? Center(
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primary,
                          ),
                        ),
                      )
                    : null,
              ),
              const SizedBox(width: 14),
              Text(
                label,
                style: AppTheme.inter(size: 14, weight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
