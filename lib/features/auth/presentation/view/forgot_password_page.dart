import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050505),
      body: SafeArea(
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is PasswordResetSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Reset email sent successfully")),
              );
            }

            if (state is AuthError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            final size = MediaQuery.of(context).size;

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 22),

              child: Column(
                children: [
                  SizedBox(height: size.height * 0.03),

                  /// BACK BUTTON
                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },

                      child: Container(
                        height: 44,
                        width: 44,

                        decoration: BoxDecoration(
                          color: Colors.black,

                          borderRadius: BorderRadius.circular(14),

                          border: Border.all(
                            color: Colors.white.withOpacity(0.08),
                          ),
                        ),

                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: size.height * 0.04),

                  /// LOGO
                  Container(
                    height: 78,
                    width: 78,

                    decoration: BoxDecoration(
                      color: const Color(0xFFE2BE33),
                      shape: BoxShape.circle,

                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFE2BE33).withOpacity(0.35),

                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ],
                    ),

                    child: const Icon(
                      Icons.lock_reset_rounded,
                      size: 38,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: size.height * 0.035),

                  /// TITLE
                  const Text(
                    "Forgot Password?",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  /// SUBTITLE
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),

                    child: Text(
                      "Enter your registered email address and we'll send you a password reset link.",

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Colors.white.withOpacity(0.65),

                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),
                  ),

                  SizedBox(height: size.height * 0.045),

                  /// EMAIL FIELD
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black,

                      borderRadius: BorderRadius.circular(20),

                      border: Border.all(color: Colors.white.withOpacity(0.08)),
                    ),

                    child: TextField(
                      controller: emailController,

                      style: const TextStyle(color: Colors.white, fontSize: 16),

                      cursorColor: const Color(0xFFE2BE33),

                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.black,

                        border: InputBorder.none,

                        hintText: "Email Address",

                        hintStyle: TextStyle(
                          color: Colors.white.withOpacity(0.45),
                        ),

                        prefixIcon: const Icon(
                          Icons.email_outlined,
                          color: Colors.white70,
                        ),

                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 20,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: size.height * 0.04),

                  /// BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 56,

                    child: ElevatedButton(
                      onPressed: () {
                        context.read<AuthBloc>().add(
                          ForgotPasswordEvent(
                            email: emailController.text.trim(),
                          ),
                        );
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE2BE33),

                        elevation: 10,

                        shadowColor: const Color(0xFFE2BE33).withOpacity(0.4),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                      ),

                      child: state is AuthLoading
                          ? const SizedBox(
                              height: 24,
                              width: 24,

                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: Colors.black,
                              ),
                            )
                          : const Text(
                              "Send Reset Link",

                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),

                  SizedBox(height: size.height * 0.03),

                  /// LOGIN TEXT
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Text(
                        "Remember your password? ",

                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),

                          fontSize: 14,
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },

                        child: const Text(
                          "Login",

                          style: TextStyle(
                            color: Color(0xFFE2BE33),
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
}
