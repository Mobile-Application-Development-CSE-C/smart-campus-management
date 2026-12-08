import 'package:material_ui/material_ui.dart';

import '../../models/demo_user.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_colors.dart';
import '../../widgets/campus_logo.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';

/// Unified institutional sign-in screen for Smart Campus Management System.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _authErrorMessage;

  @override
  void initState() {
    super.initState();
    DemoAuthService.logout();
  }

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _clearAuthError() {
    if (_authErrorMessage != null) {
      setState(() {
        _authErrorMessage = null;
      });
    }
  }

  void _handleSignIn() {
    FocusScope.of(context).unfocus();
    _clearAuthError();

    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final result = DemoAuthService.authenticate(
      userId: _identifierController.text,
      password: _passwordController.text,
    );

    if (!result.isSuccess) {
      setState(() {
        _authErrorMessage = result.errorMessage;
      });
      return;
    }

    final user = result.user!;
    Navigator.of(context).pushReplacementNamed(
      AppRoutes.routeForRole(user.role),
    );
  }

  void _handleForgotPassword() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'Forgot Password',
          style: TextStyle(
            color: AppColors.primaryNavy,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: const Text(
          'Password reset is not connected in this UI phase. Please contact '
          'your campus IT helpdesk or wait for the authentication phase.',
          style: TextStyle(
            color: AppColors.secondaryText,
            height: 1.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text(
              'Close',
              style: TextStyle(
                color: AppColors.primaryNavy,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // College Logo & Institutional Branding
                  const Center(
                    child: CampusLogo(size: 64),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Smart Campus',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryNavy,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Campus Management System',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      color: AppColors.secondaryText,
                    ),
                  ),
                  const SizedBox(height: 26),

                  // Sign-In Form Card
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.border),
                      boxShadow: const [
                        BoxShadow(
                          color: AppColors.shadow,
                          blurRadius: 18,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Welcome Back!',
                            style: textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Sign in using your institutional account.',
                            style: textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 22),

                          CustomTextField(
                            controller: _identifierController,
                            label: 'Institutional ID / Email',
                            hintText: 'Enter your User ID (e.g. STU001)',
                            prefixIcon: Icons.badge_outlined,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            onChanged: (_) => _clearAuthError(),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter your institutional ID or email.';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 18),

                          CustomTextField(
                            controller: _passwordController,
                            label: 'Password',
                            hintText: 'Enter your password',
                            prefixIcon: Icons.lock_outline_rounded,
                            isPassword: true,
                            textInputAction: TextInputAction.done,
                            onChanged: (_) => _clearAuthError(),
                            onFieldSubmitted: (_) => _handleSignIn(),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter your password.';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 8),

                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: _handleForgotPassword,
                              style: TextButton.styleFrom(
                                foregroundColor: AppColors.teal,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                              ),
                              child: const Text(
                                'Forgot Password?',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          if (_authErrorMessage != null) ...[
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFEF2F2),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: AppColors.error.withValues(alpha: 0.4),
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.error_outline_rounded,
                                    color: AppColors.error,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      _authErrorMessage!,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.error,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          const SizedBox(height: 12),

                          CustomButton(
                            label: 'Sign In',
                            trailingIcon: Icons.arrow_forward_rounded,
                            onPressed: _handleSignIn,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Authorized Access Footer
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.verified_user_outlined,
                        size: 16,
                        color: AppColors.secondaryText,
                      ),
                      SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          'Authorized students, staff and administrators only.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: AppColors.secondaryText,
                          ),
                        ),
                      ),
                    ],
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
