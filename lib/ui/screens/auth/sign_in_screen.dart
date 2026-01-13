import 'package:ezgigs/core/constant/app_colors.dart';
import 'package:ezgigs/core/theme/app_text_styles.dart';
import 'package:ezgigs/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:provider/provider.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  late TextEditingController phoneController;
  late TextEditingController emailController;
  late TextEditingController passwordController;

  bool isEmailMode = false;

  String initialCountry = 'IN';
  PhoneNumber number = PhoneNumber(isoCode: 'IN');

  @override
  void initState() {
    super.initState();
    phoneController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final maxContentWidth = constraints.maxWidth > 600
              ? 520.0
              : constraints.maxWidth;
          return Container(
            padding: const EdgeInsets.all(14),
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.0, 0.2, 0.3],
                colors: [
                  AppColors.starGold,
                  AppColors.starGold,
                  AppColors.background,
                ],
              ),
            ),
            child: SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxContentWidth),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 60),
                        Center(
                          child: Image.asset("assets/images/app_icon.png"),
                        ),
                        const SizedBox(height: 32),
                        const Text(
                          'Get Started with EZGigs',
                          style: AppTextStyles.headingBold,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Connecting you to real opportunities,\nanytime anywhere',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bodySmall,
                        ),
                        const SizedBox(height: 32),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _socialButton('assets/images/google_icon.png'),
                            const SizedBox(width: 16),
                            _socialButton('assets/images/apple_icon.png'),
                          ],
                        ),
                        const SizedBox(height: 24),
                        const Text('Or', style: AppTextStyles.bodySmall),
                        const SizedBox(height: 24),
                        if (!isEmailMode)
                          Row(
                            children: [
                              Flexible(
                                flex: 4,
                                child: SizedBox(
                                  height: 56,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.lightGrey,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: InternationalPhoneNumberInput(
                                      onInputChanged: (n) {},
                                      selectorConfig: const SelectorConfig(
                                        selectorType:
                                            PhoneInputSelectorType.BOTTOM_SHEET,
                                        showFlags: true,
                                        useEmoji: true,
                                        setSelectorButtonAsPrefixIcon: false,
                                        leadingPadding: 12,
                                      ),
                                      inputDecoration: const InputDecoration(
                                        border: InputBorder.none,
                                        enabledBorder: InputBorder.none,
                                        focusedBorder: InputBorder.none,
                                        isDense: true,
                                        contentPadding: EdgeInsets.zero,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Flexible(
                                flex: 6,
                                child: _inputContainer(
                                  child: TextField(
                                    controller: phoneController,
                                    keyboardType: TextInputType.phone,
                                    decoration: _inputDecoration(
                                      "8543678940",
                                      Icons.phone_outlined,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        else
                          Column(
                            children: [
                              _inputContainer(
                                child: TextField(
                                  controller: emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  decoration: _inputDecoration(
                                    "Email ID",
                                    Icons.email_outlined,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              _inputContainer(
                                child: TextField(
                                  controller: passwordController,
                                  obscureText: true,
                                  decoration: _inputDecoration(
                                    "Password",
                                    Icons.lock_outline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        const SizedBox(height: 16),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              isEmailMode = !isEmailMode;
                            });
                          },
                          style: TextButton.styleFrom(
                            backgroundColor: AppColors.lightGrey,
                            shape: const StadiumBorder(),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                          ),
                          child: Text(
                            isEmailMode ? 'Use Phone Number' : 'Use Email ID',
                            style: const TextStyle(
                              decoration: TextDecoration.underline,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: Consumer<AuthProvider>(
                            builder: (_, auth, __) {
                              return ElevatedButton(
                                onPressed: auth.isLoading
                                    ? null
                                    : () async {
                                        if (!isEmailMode) {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                'Use Email ID to login',
                                              ),
                                            ),
                                          );
                                          return;
                                        }

                                        await auth.loginWithEmail(
                                          email: emailController.text.trim(),
                                          password: passwordController.text
                                              .trim(),
                                        );

                                        if (auth.errorMessage != null &&
                                            context.mounted) {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(auth.errorMessage!),
                                            ),
                                          );
                                        }
                                      },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primaryButton,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                                child: auth.isLoading
                                    ? const CircularProgressIndicator(
                                        color: Colors.white,
                                      )
                                    : const Text(
                                        'Verify',
                                        style: AppTextStyles.buttonLabel,
                                      ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 20),
                        Align(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 360),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.lightGrey,
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    "Don't have account ",
                                    style: AppTextStyles.bodySmall,
                                  ),
                                  GestureDetector(
                                    onTap: () {},
                                    child: const Text(
                                      "Sign up",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        decoration: TextDecoration.underline,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 60),
                        const Text(
                          'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of classical Latin literature from 45 BC',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 10, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _inputContainer({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }

  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon),
      border: InputBorder.none,
      contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
    );
  }

  Widget _socialButton(String iconPath) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.lightGrey,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Image.asset(iconPath),
    );
  }
}
