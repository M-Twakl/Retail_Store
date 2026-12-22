import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/localization/locale_cubit.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/widgets/network_image_with_fallback.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../onboarding/presentation/pages/on_boarding_screen.dart';
import '../cubit/profile_cubit.dart';
import '../widgets/profile_item_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().loadProfile();
  }

  void _showEditProfileDialog(BuildContext context, ProfileState state) {
    final l10n = AppLocalizations.of(context);
    final user = state.user;
    if (user == null) return;

    final firstCtrl = TextEditingController(text: user.firstName);
    final lastCtrl = TextEditingController(text: user.lastName);
    final emailCtrl = TextEditingController(text: user.email);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.tr('editProfile')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: firstCtrl,
              decoration: InputDecoration(labelText: l10n.tr('firstName')),
            ),
            TextField(
              controller: lastCtrl,
              decoration: InputDecoration(labelText: l10n.tr('lastName')),
            ),
            TextField(
              controller: emailCtrl,
              decoration: InputDecoration(labelText: l10n.tr('email')),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.tr('cancel')),
          ),
          ElevatedButton(
            onPressed: () async {
              await context.read<ProfileCubit>().updateProfile(
                    firstName: firstCtrl.text,
                    lastName: lastCtrl.text,
                    email: emailCtrl.text,
                  );
              if (!dialogContext.mounted) return;
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.tr('profileUpdated')),
                  backgroundColor: AppColors.green,
                ),
              );
            },
            child: Text(l10n.tr('save')),
          ),
        ],
      ),
    );
  }

  void _showChangePasswordDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.tr('changePassword')),
        content: TextField(
          controller: ctrl,
          obscureText: true,
          decoration: InputDecoration(labelText: l10n.tr('newPassword')),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.tr('cancel')),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.tr('passwordUpdated')),
                  backgroundColor: AppColors.green,
                ),
              );
            },
            child: Text(l10n.tr('save')),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textColor = AppTextStyles.adaptiveTextColor(context);
    final isDark = context.watch<ThemeCubit>().isDark;
    final currentLocale = context.watch<LocaleCubit>().state;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.tr('profile'), style: AppTextStyles.kText24Primary),
      ),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          final authState = context.watch<AuthCubit>().state;
          final user = state.user ??
              (authState is AuthAuthenticated ? authState.user : null);
          return SingleChildScrollView(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.primaryColor,
                            width: 2.5,
                          ),
                        ),
                        child: ClipOval(
                          child: NetworkImageWithFallback(
                            imageUrl: (user != null &&
                                    user.image.isNotEmpty &&
                                    !user.image.contains('dummyjson.com/icon'))
                                ? user.image
                                : AppAssets.userAvatar,
                            fallbackAsset: AppAssets.userAvatar,
                            width: 96,
                            height: 96,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      if (user != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          user.fullName.isNotEmpty
                              ? user.fullName
                              : user.username,
                          style: AppTextStyles.kText20Brown.copyWith(
                            color: textColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          user.email,
                          style: TextStyle(
                            color: AppTextStyles.adaptiveSecondaryColor(
                              context,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                ProfileItemWidget(
                  title: l10n.tr('editProfile'),
                  icon: Icons.person,
                  onTap: () => _showEditProfileDialog(context, state),
                ),
                ProfileItemWidget(
                  title: l10n.tr('changePassword'),
                  icon: Icons.key,
                  onTap: () => _showChangePasswordDialog(context),
                ),
                ProfileItemWidget(
                  title: l10n.tr('myCards'),
                  icon: Icons.credit_card,
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.tr('cardsPlaceholder'))),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 12,
                  ),
                  child: Text(
                    l10n.tr('appSettings'),
                    style: AppTextStyles.kText24Primary,
                  ),
                ),
                SwitchListTile(
                  value: state.notificationsEnabled,
                  onChanged: (value) =>
                      context.read<ProfileCubit>().toggleNotifications(value),
                  secondary: Icon(Icons.notifications, size: 28, color: textColor),
                  title: Text(
                    l10n.tr('notifications'),
                    style: AppTextStyles.kText20Brown
                        .copyWith(color: textColor, fontSize: 18),
                  ),
                  activeTrackColor: AppColors.primaryColor,
                ),
                SwitchListTile(
                  value: isDark,
                  onChanged: (_) => context.read<ThemeCubit>().toggleTheme(),
                  secondary: Icon(Icons.dark_mode, size: 28, color: textColor),
                  title: Text(
                    l10n.tr('darkMode'),
                    style: AppTextStyles.kText20Brown
                        .copyWith(color: textColor, fontSize: 18),
                  ),
                  activeTrackColor: AppColors.primaryColor,
                ),
                ListTile(
                  leading: Icon(Icons.language, color: textColor, size: 28),
                  title: Text(
                    l10n.tr('language'),
                    style: AppTextStyles.kText20Brown
                        .copyWith(color: textColor, fontSize: 18),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        currentLocale.languageCode == 'ar'
                            ? l10n.tr('arabic')
                            : l10n.tr('english'),
                        style: AppTextStyles.kText17Brown
                            .copyWith(color: textColor, fontSize: 15),
                      ),
                      const SizedBox(width: 4),
                      Icon(Icons.keyboard_arrow_right, color: textColor),
                    ],
                  ),
                  onTap: () {
                    final next = currentLocale.languageCode == 'en'
                        ? const Locale('ar')
                        : const Locale('en');
                    context.read<LocaleCubit>().setLocale(next);
                  },
                ),
                ProfileItemWidget(
                  showArrow: false,
                  title: l10n.tr('logout'),
                  icon: Icons.logout,
                  onTap: () async {
                    await context.read<AuthCubit>().logout();
                    if (!context.mounted) return;
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (_) => const OnBoardingScreen(),
                      ),
                      (_) => false,
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
