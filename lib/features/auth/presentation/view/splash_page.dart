import 'dart:async';

import 'package:barber_booking_app/core/routes/app_go_router.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkAuthState(context);
    });
  }

  Future<void> checkAuthState(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 2));

    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      context.go(AppRoutes.onboardingScreen);
      return;
    }

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(currentUser.uid)
        .get();

    if (!doc.exists) {
      context.go(AppRoutes.onboardingScreen);
      return;
    }

    final role = doc.data()?['role'];

    if (role == "barber") {
      context.go(AppRoutes.barberDashboard);
    } else {
      context.go(AppRoutes.customerDashboard);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            const SizedBox(height: 30),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  // Logo
                  Container(
                    height: 120,
                    width: 120,

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,

                      color: Colors.white.withOpacity(0.03),

                      border: Border.all(color: Colors.white.withOpacity(0.05)),

                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFFC107).withOpacity(0.18),

                          blurRadius: 45,
                          spreadRadius: 6,
                        ),
                      ],
                    ),

                    child: const Center(
                      child: Icon(
                        Icons.content_cut_rounded,

                        color: Color(0xFFFFC107),

                        size: 48,
                      ),
                    ),
                  ),

                  const SizedBox(height: 42),

                  // Title
                  const Text(
                    "Let's Cut",

                    style: TextStyle(
                      color: Colors.white,

                      fontSize: 40,

                      fontWeight: FontWeight.w700,

                      letterSpacing: 0.3,
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Subtitle
                  Text(
                    "PREMIUM GROOMING EXPERIENCE",

                    style: TextStyle(
                      color: const Color(0xFFFFC107).withOpacity(0.95),

                      fontSize: 12,

                      fontWeight: FontWeight.w600,

                      letterSpacing: 2.5,
                    ),
                  ),

                  const SizedBox(height: 50),

                  // Loader
                  SizedBox(
                    width: 26,
                    height: 26,

                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,

                      color: const Color(0xFFFFC107),

                      backgroundColor: Colors.white.withOpacity(0.08),
                    ),
                  ),
                ],
              ),
            ),

            // Bottom
            Padding(
              padding: const EdgeInsets.only(bottom: 30),

              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      _dot(isActive: true),

                      const SizedBox(width: 8),

                      _dot(),

                      const SizedBox(width: 8),

                      _dot(),
                    ],
                  ),

                  const SizedBox(height: 18),

                  Text(
                    "Book • Style • Groom",

                    style: TextStyle(
                      color: Colors.white.withOpacity(0.45),

                      fontSize: 13,

                      fontWeight: FontWeight.w400,

                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _dot({bool isActive = false}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),

      height: 8,

      width: isActive ? 22 : 8,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),

        color: isActive
            ? const Color(0xFFFFC107)
            : const Color(0xFFFFC107).withOpacity(0.25),
      ),
    );
  }
}
