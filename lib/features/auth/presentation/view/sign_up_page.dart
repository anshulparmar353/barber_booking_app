import 'package:barber_booking_app/core/routes/app_go_router.dart';
import 'package:barber_booking_app/features/auth/presentation/view/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class SignupScreen extends StatefulWidget {

  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;

  String selectedRole = "customer";

  final nameController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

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
                      Icons.content_cut_rounded,

                      size: 36,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: size.height * 0.025),

                  /// APP NAME
                  const Text(
                    "Let's Cut",

                    style: TextStyle(
                      color: Color(0xFFE2BE33),

                      fontSize: 28,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// TITLE
                  const Text(
                    "Create Account",

                    style: TextStyle(
                      color: Colors.white,

                      fontSize: 28,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  /// SUBTITLE
                  Text(
                    "Join the premium grooming experience",

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),

                      fontSize: 14,
                    ),
                  ),

                  SizedBox(height: size.height * 0.04),

                  /// NAME
                  _buildTextField(
                    controller: nameController,

                    hintText: "Full Name",

                    icon: Icons.person_outline,
                  ),

                  const SizedBox(height: 14),

                  /// EMAIL
                  _buildTextField(
                    controller: emailController,

                    hintText: "Email Address",

                    icon: Icons.email_outlined,
                  ),

                  const SizedBox(height: 14),

                  /// PASSWORD
                  _buildTextField(
                    controller: passwordController,

                    hintText: "Password",

                    icon: Icons.lock_outline,

                    isPassword: true,
                  ),

                  const SizedBox(height: 14),

                  /// CONFIRM PASSWORD
                  _buildTextField(
                    controller: confirmPasswordController,

                    hintText: "Confirm Password",

                    icon: Icons.lock_outline,

                    isConfirmPassword: true,
                  ),

                  SizedBox(height: size.height * 0.035),

                  /// ROLE TITLE
                  const Align(
                    alignment: Alignment.centerLeft,

                    child: Text(
                      "Choose Role",

                      style: TextStyle(
                        color: Colors.white,

                        fontSize: 18,

                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// ROLE CARDS
                  Row(
                    children: [
                      Expanded(
                        child: _roleCard(
                          title: "Customer",

                          icon: Icons.person_outline,

                          role: "customer",
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: _roleCard(
                          title: "Barber",

                          icon: Icons.content_cut_rounded,

                          role: "barber",
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: size.height * 0.04),

                  /// BUTTON
                  SizedBox(
                    width: double.infinity,

                    height: 54,

                    child: ElevatedButton(
                      onPressed: () {
                        if (passwordController.text.trim() !=
                            confirmPasswordController.text.trim()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Passwords do not match"),
                            ),
                          );

                          return;
                        }

                        context.read<AuthBloc>().add(
                          RegisterEvent(
                            name: nameController.text.trim(),

                            email: emailController.text.trim(),

                            password: passwordController.text.trim(),

                            role: selectedRole,
                          ),
                        );
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE2BE33),

                        elevation: 8,

                        shadowColor: const Color(0xFFE2BE33).withOpacity(0.4),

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
                              "Create Account",

                              style: TextStyle(
                                color: Colors.black,

                                fontSize: 16,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),

                  SizedBox(height: size.height * 0.03),

                  /// LOGIN
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Text(
                        "Already have an account? ",

                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),

                          fontSize: 13,
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,

                            MaterialPageRoute(
                              builder: (_) => LoginScreen(),
                            ),
                          );
                        },

                        child: const Text(
                          "Login",

                          style: TextStyle(
                            color: Color(0xFFE2BE33),

                            fontSize: 13,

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
    bool isConfirmPassword = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,

        borderRadius: BorderRadius.circular(18),

        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),

      child: TextField(
        controller: controller,

        obscureText: isPassword
            ? isPasswordHidden
            : isConfirmPassword
            ? isConfirmPasswordHidden
            : false,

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

          suffixIcon: isPassword || isConfirmPassword
              ? IconButton(
                  splashRadius: 20,

                  onPressed: () {
                    setState(() {
                      if (isPassword) {
                        isPasswordHidden = !isPasswordHidden;
                      } else {
                        isConfirmPasswordHidden = !isConfirmPasswordHidden;
                      }
                    });
                  },

                  icon: Icon(
                    (isPassword && isPasswordHidden) ||
                            (isConfirmPassword && isConfirmPasswordHidden)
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

  Widget _roleCard({
    required String title,
    required IconData icon,
    required String role,
  }) {
    final isSelected = selectedRole == role;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedRole = role;
        });
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),

        padding: const EdgeInsets.symmetric(vertical: 18),

        decoration: BoxDecoration(
          color: Colors.black,

          borderRadius: BorderRadius.circular(18),

          border: Border.all(
            color: isSelected
                ? const Color(0xFFE2BE33)
                : Colors.white.withOpacity(0.08),

            width: 1.3,
          ),
        ),

        child: Column(
          children: [
            Container(
              height: 54,
              width: 54,

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),

                shape: BoxShape.circle,
              ),

              child: Icon(
                icon,

                color: isSelected ? const Color(0xFFE2BE33) : Colors.white54,

                size: 28,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              title,

              style: TextStyle(
                color: isSelected ? const Color(0xFFE2BE33) : Colors.white,

                fontSize: 15,

                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
