import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_form_field.dart';
import '../../../home_navigator/presentation/pages/home_navigator_screen.dart';
import '../../../onboarding/presentation/pages/on_boarding_screen.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().signUp(
            username: _usernameController.text,
            email: _emailController.text,
            password: _passwordController.text,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textColor = AppTextStyles.adaptiveTextColor(context);

    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const HomeNavigatorScreen()),
          );
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: AppColors.red),
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, size: 24),
              color: AppColors.primaryColor,
              onPressed: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const OnBoardingScreen()),
              ),
            ),
            title: Text(l10n.tr('signUp'), style: AppTextStyles.kText24Primary),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(AppAssets.signUpImage, height: 220),
                  const SizedBox(height: 16),
                  Text(
                    l10n.tr('signUpPrompt'),
                    style: AppTextStyles.kText20Brown.copyWith(
                      color: textColor,
                      fontSize: 17,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppFormField(
                    hintText: l10n.tr('username'),
                    controller: _usernameController,
                    textInputAction: TextInputAction.next,
                    validator: (v) =>
                        Validators.requiredField(v, l10n.tr('fieldRequired')),
                  ),
                  const SizedBox(height: 12),
                  AppFormField(
                    hintText: l10n.tr('email'),
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    validator: (v) => Validators.email(
                      v,
                      l10n.tr('fieldRequired'),
                      l10n.tr('invalidEmail'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  AppFormField(
                    hintText: l10n.tr('password'),
                    showEyeIcon: true,
                    controller: _passwordController,
                    textInputAction: TextInputAction.next,
                    validator: (v) => Validators.password(
                      v,
                      l10n.tr('fieldRequired'),
                      l10n.tr('shortPassword'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  AppFormField(
                    hintText: l10n.tr('confirmPassword'),
                    showEyeIcon: true,
                    controller: _confirmPasswordController,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _submit(),
                    validator: (v) => Validators.confirmPassword(
                      v,
                      _passwordController.text,
                      l10n.tr('fieldRequired'),
                      l10n.tr('passwordMismatch'),
                    ),
                  ),
                  const SizedBox(height: 24),
                  AppButton(
                    text: l10n.tr('signUp'),
                    isLoading: isLoading,
                    onPressed: _submit,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
