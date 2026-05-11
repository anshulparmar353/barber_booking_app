import 'package:barber_booking_app/core/routes/app_go_router.dart';
import 'package:barber_booking_app/features/auth/presentation/view/forgot_password_page.dart';
import 'package:barber_booking_app/features/auth/presentation/view/sign_up_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isPasswordHidden = true;

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF050505),

      body: SafeArea(
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            
            if (state is AuthAuthenticated) {
              if (state.user.role == "barber") {
                context.go(AppRoutes.barberDashboard);
              } else {
                context.go(AppRoutes.customerDashboard);
              }
            }

            if (state is AuthError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },

          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 22),

              child: Column(
                children: [
                  SizedBox(height: size.height * 0.05),

                  /// LOGO
                  Container(
                    height: 78,
                    width: 78,

                    decoration: BoxDecoration(
                      color: const Color(0xFFE4C13B),

                      shape: BoxShape.circle,

                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFE4C13B).withOpacity(0.35),

                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ],
                    ),

                    child: const Icon(
                      Icons.content_cut_rounded,

                      size: 36,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: size.height * 0.03),

                  /// APP NAME
                  const Text(
                    "Let's Cut",

                    style: TextStyle(
                      color: Colors.white,

                      fontSize: 28,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// TITLE
                  const Text(
                    "Welcome Back",

                    style: TextStyle(
                      color: Colors.white,

                      fontSize: 22,

                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 8),

                  /// SUBTITLE
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),

                    child: Text(
                      "Sign in to continue your grooming experience",

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Colors.white.withOpacity(0.65),

                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ),

                  SizedBox(height: size.height * 0.045),

                  /// EMAIL
                  _buildTextField(
                    controller: emailController,

                    hintText: "Email Address",

                    icon: Icons.email_outlined,
                  ),

                  const SizedBox(height: 16),

                  /// PASSWORD
                  _buildTextField(
                    controller: passwordController,

                    hintText: "Password",

                    icon: Icons.lock_outline,

                    isPassword: true,
                  ),

                  const SizedBox(height: 12),

                  /// FORGOT PASSWORD
                  Align(
                    alignment: Alignment.centerRight,

                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (_) => const ForgotPasswordScreen(),
                          ),
                        );
                      },

                      child: const Text(
                        "Forgot Password?",

                        style: TextStyle(
                          color: Color(0xFFE4C13B),

                          fontSize: 13,

                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: size.height * 0.035),

                  /// LOGIN BUTTON
                  SizedBox(
                    width: double.infinity,

                    height: 54,

                    child: ElevatedButton(
                      onPressed: () {
                        context.read<AuthBloc>().add(
                          LoginEvent(
                            email: emailController.text.trim(),

                            password: passwordController.text.trim(),
                          ),
                        );
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE4C13B),

                        elevation: 8,

                        shadowColor: const Color(0xFFE4C13B).withOpacity(0.4),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                      ),

                      child: state is AuthLoading
                          ? const SizedBox(
                              height: 22,

                              width: 22,

                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,

                                color: Colors.black,
                              ),
                            )
                          : const Text(
                              "Login",

                              style: TextStyle(
                                color: Colors.black,

                                fontSize: 17,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),

                  SizedBox(height: size.height * 0.035),

                  /// DIVIDER
                  Row(
                    children: [
                      Expanded(
                        child: Divider(color: Colors.white.withOpacity(0.12)),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),

                        child: Text(
                          "Or continue with",

                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),

                            fontSize: 13,
                          ),
                        ),
                      ),

                      Expanded(
                        child: Divider(color: Colors.white.withOpacity(0.12)),
                      ),
                    ],
                  ),

                  SizedBox(height: size.height * 0.03),

                  /// GOOGLE BUTTON
                  SizedBox(
                    width: double.infinity,

                    height: 54,

                    child: OutlinedButton(
                      onPressed: () {
                        context.read<AuthBloc>().add(GoogleSignInEvent());
                      },

                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.white.withOpacity(0.08)),

                        backgroundColor: Colors.black,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),

                      child: const Text(
                        "Continue with Google",

                        style: TextStyle(
                          color: Colors.white,

                          fontWeight: FontWeight.w600,

                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: size.height * 0.035),

                  /// SIGNUP
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Text(
                        "Don't have an account? ",

                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),

                          fontSize: 14,
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,

                            MaterialPageRoute(builder: (_) => SignupScreen()),
                          );
                        },

                        child: const Text(
                          "Create Account",

                          style: TextStyle(
                            color: Color(0xFFE4C13B),

                            fontSize: 14,

                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: size.height * 0.04),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,

    required String hintText,

    required IconData icon,

    bool isPassword = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,

        borderRadius: BorderRadius.circular(18),

        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),

      child: TextField(
        controller: controller,

        obscureText: isPassword ? isPasswordHidden : false,

        style: const TextStyle(color: Colors.white, fontSize: 15),

        cursorColor: const Color(0xFFE2BE33),

        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.black,

          border: InputBorder.none,

          hintText: hintText,

          hintStyle: TextStyle(
            color: Colors.white.withOpacity(0.45),

            fontSize: 14,
          ),

          prefixIcon: Icon(icon, color: Colors.white70, size: 21),

          suffixIcon: isPassword
              ? IconButton(
                  splashRadius: 20,

                  onPressed: () {
                    setState(() {
                      isPasswordHidden = !isPasswordHidden;
                    });
                  },

                  icon: Icon(
                    isPasswordHidden
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,

                    color: Colors.white70,
                  ),
                )
              : null,

          contentPadding: const EdgeInsets.symmetric(vertical: 18),
        ),
      ),
    );
  }
}
