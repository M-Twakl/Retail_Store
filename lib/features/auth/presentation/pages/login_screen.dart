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
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().login(
            usernameOrEmail: _usernameController.text,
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
            title: Text(l10n.tr('signIn'), style: AppTextStyles.kText24Primary),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(AppAssets.signInImage, height: 220),
                  const SizedBox(height: 16),
                  Text(
                    l10n.tr('signInPrompt'),
                    style: AppTextStyles.kText20Brown.copyWith(
                      color: textColor,
                      fontSize: 17,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppFormField(
                    hintText: l10n.tr('usernameOrEmail'),
                    controller: _usernameController,
                    textInputAction: TextInputAction.next,
                    validator: (v) =>
                        Validators.requiredField(v, l10n.tr('fieldRequired')),
                  ),
                  const SizedBox(height: 14),
                  AppFormField(
                    hintText: l10n.tr('password'),
                    showEyeIcon: true,
                    controller: _passwordController,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _submit(),
                    validator: (v) => Validators.password(
                      v,
                      l10n.tr('fieldRequired'),
                      l10n.tr('shortPassword'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          _usernameController.text = 'emilys';
                          _passwordController.text = 'emilyspassword';
                        },
                        child: Text(
                          l10n.tr('fillDemo'),
                          style: const TextStyle(color: AppColors.primaryColor),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(l10n.tr('forgotPasswordMessage')),
                            ),
                          );
                        },
                        child: Text(
                          l10n.tr('forgotPassword'),
                          style: AppTextStyles.kText18Primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  AppButton(
                    text: l10n.tr('signIn'),
                    isLoading: isLoading,
                    onPressed: _submit,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        l10n.tr('dontHaveAccount'),
                        style: AppTextStyles.kText17Brown
                            .copyWith(color: textColor, fontSize: 15),
                      ),
                      TextButton(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const SignupScreen(),
                          ),
                        ),
                        child: Text(
                          l10n.tr('signUp'),
                          style: AppTextStyles.kText20Primary
                              .copyWith(fontSize: 17),
                        ),
                      ),
                    ],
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
