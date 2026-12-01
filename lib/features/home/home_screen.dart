import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/constants/app_constants.dart';
import '../../features/settings/settings_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1900),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(settingsProvider);
    final menuItems = <_HomeMenuTile>[
      _HomeMenuTile(
        accent: AppColors.teal,
        icon: Icons.groups_rounded,
        title: context.tr('trusted_circle_title'),
        subtitle: context.tr('trusted_circle_subtitle'),
        onTap: () => context.go(AppConstants.routeTrustedCircle),
      ),
      _HomeMenuTile(
        accent: AppColors.blue,
        icon: Icons.map_rounded,
        title: context.tr('places_title'),
        subtitle: context.tr('places_subtitle'),
        onTap: () => context.go(AppConstants.routeNearbyPlaces),
      ),
      _HomeMenuTile(
        accent: AppColors.purple,
        icon: Icons.shield_outlined,
        title: context.tr('digital_safety_title'),
        subtitle: context.tr('digital_home_subtitle'),
        onTap: () => context.go(AppConstants.routeDigitalSafety),
      ),
      _HomeMenuTile(
        accent: AppColors.teal,
        icon: Icons.shield_moon_outlined,
        title: context.tr('safety_plan_title'),
        subtitle: context.tr('safety_plan_home_subtitle'),
        onTap: () => context.go(AppConstants.routeSafetyPlan),
      ),
      _HomeMenuTile(
        accent: AppColors.teal,
        icon: Icons.mic_rounded,
        title: context.tr('talk'),
        subtitle: context.tr('talk_sub'),
        onTap: () => context.go(AppConstants.routeTalk),
      ),
      _HomeMenuTile(
        accent: AppColors.yellow,
        icon: Icons.forum_rounded,
        title: context.tr('phrases'),
        subtitle: context.tr('phrases_sub'),
        onTap: () => context.go(AppConstants.routePhrases),
      ),
      _HomeMenuTile(
        accent: AppColors.blue,
        icon: Icons.badge_rounded,
        title: context.tr('my_id'),
        subtitle: context.tr('my_id_sub'),
        onTap: () => context.go(AppConstants.routeIdCard),
      ),
      _HomeMenuTile(
        accent: AppColors.purple,
        icon: Icons.school_rounded,
        title: context.tr('learn'),
        subtitle: context.tr('learn_sub'),
        onTap: () => context.go(AppConstants.routeLearn),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text('SILENTHELP', style: AppTextStyles.heading2),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 28.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              profileAsync.when(
                data: (profile) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getTimeBasedGreeting(context),
                      style: AppTextStyles.captionSecondary,
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      profile.name,
                      style: AppTextStyles.heading1.copyWith(fontSize: 28.sp),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      context.tr('home_sub'),
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                loading: () => ShimmerLoader(),
                error: (err, stack) => Text(context.tr('home_profile_error')),
              ),

              SizedBox(height: 30.h),

              _buildPulsingSosButton(context),

              SizedBox(height: 16.h),
              ...List.generate(4, (row) {
                return Column(
                  children: [
                    SizedBox(
                      height: 158.h,
                      child: Row(
                        children: [
                          Expanded(child: menuItems[row * 2]),
                          Expanded(child: menuItems[row * 2 + 1]),
                        ],
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPulsingSosButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.go(AppConstants.routeEmergency);
      },
      child: ScaleTransition(
        scale: Tween(begin: 1.0, end: 1.015).animate(
          CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
        ),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 28.h),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFFF5B58), Color(0xFFB72835)],
            ),
            borderRadius: BorderRadius.circular(22.r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.2),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.red.withValues(alpha: 0.28),
                blurRadius: 28.r,
                spreadRadius: 2.r,
                offset: Offset(0, 8.h),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.tr('sos'),
                style: AppTextStyles.heading2.copyWith(
                  color: AppColors.textPrimary,
                  fontSize: 23.sp,
                ),
              ),
              SizedBox(height: 7.h),
              Text(
                context.tr('sos_sub'),
                style: AppTextStyles.bodySmall.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getTimeBasedGreeting(BuildContext context) {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return context.tr('greeting_morning');
    } else if (hour >= 12 && hour < 17) {
      return context.tr('greeting_afternoon');
    } else {
      return context.tr('greeting_evening');
    }
  }
}

class _HomeMenuTile extends StatelessWidget {
  final Color accent;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _HomeMenuTile({
    required this.accent,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '$title. $subtitle',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18.r),
          child: SizedBox.expand(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 62.w,
                    height: 62.w,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          accent.withValues(alpha: 0.3),
                          accent.withValues(alpha: 0.12),
                        ],
                      ),
                      border: Border.all(
                        color: accent.withValues(alpha: 0.2),
                      ),
                      borderRadius: BorderRadius.circular(20.r),
                      boxShadow: [
                        BoxShadow(
                          color: accent.withValues(alpha: 0.2),
                          blurRadius: 24.r,
                          spreadRadius: 1.r,
                        ),
                      ],
                    ),
                    child: Icon(icon, color: accent, size: 32.sp),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    title,
                    style: AppTextStyles.labelMedium.copyWith(fontSize: 14.sp),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    subtitle,
                    style: AppTextStyles.captionSecondary.copyWith(
                      fontSize: 12.sp,
                      height: 1.3,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ShimmerLoader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(height: 12.h, width: 80.w, color: AppColors.card),
        SizedBox(height: 8.h),
        Container(height: 32.h, width: 200.w, color: AppColors.card),
      ],
    );
  }
}
