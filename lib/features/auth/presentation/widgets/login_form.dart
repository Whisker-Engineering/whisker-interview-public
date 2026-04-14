import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:whisker_interview/core/models/result.codegen.dart';
import 'package:whisker_interview/features/auth/auth.dart';
import 'package:whisker_interview/utils/extensions/context_extensions.dart';

class LoginForm extends ConsumerStatefulWidget {
  const LoginForm({super.key});

  @override
  ConsumerState<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends ConsumerState<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _onLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final result = await ref.read(authProvider.notifier).login(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );

    if (!mounted) return;

    setState(() => _isLoading = false);

    switch (result) {
      case ResultFailure(:final failure):
        setState(() => _errorMessage = failure.message);
      case ResultData():
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          children: [
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              autocorrect: false,
              decoration: const InputDecoration(
                hintText: 'Enter Email',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Email is required';
                }
                if (!value.contains('@')) {
                  return 'Enter a valid email';
                }
                return null;
              },
            ),
            const Gap(16),
            TextFormField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                hintText: 'Enter password',
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: context.colors.text3,
                  ),
                  onPressed: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Password is required';
                }
                return null;
              },
            ),
            const Gap(8),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () {},
                child: RichText(
                  text: TextSpan(
                    text: 'Forgot Password? ',
                    style: context.textStyles.body1,
                    children: [
                      TextSpan(
                        text: 'Reset',
                        style: context.textStyles.body1.copyWith(
                          color: context.colors.accent1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () {},
                child: RichText(
                  text: TextSpan(
                    text: 'Need an account? ',
                    style: context.textStyles.body1,
                    children: [
                      TextSpan(
                        text: 'Register',
                        style: context.textStyles.subheader1.copyWith(
                          color: context.colors.text1,
                        ),
                      ),
                      TextSpan(
                        text: ' \u2192',
                        style: context.textStyles.subheader1.copyWith(
                          color: context.colors.accent1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (_errorMessage != null) ...[
              const Gap(8),
              Text(
                _errorMessage!,
                style: context.textStyles.body1.copyWith(
                  color: context.colors.error,
                ),
              ),
            ],
            const Gap(24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _onLogin,
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Log in'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
