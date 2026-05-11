import 'package:flutter/material.dart';
import 'package:barber_booking_app/core/routes/app_go_router.dart';
import 'package:go_router/go_router.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();

  int currentIndex = 0;

  final List<Map<String, String>> onboardingData = [
    {
      "title": "Book Appointments\nInstantly",
      "subtitle":
          "Find nearby barbers and book your grooming session in seconds.",
    },
    {
      "title": "Avoid Waiting in\nQueues",
      "subtitle": "Schedule your haircut in advance and save valuable time.",
    },
    {
      "title": "Manage Grooming\nEffortlessly",
      "subtitle":
          "Track appointments, schedules, and grooming routines with ease.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },

      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.black,

        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const ClampingScrollPhysics(),

                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),

                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),

                    child: Column(
                      children: [
                        const SizedBox(height: 10),

                        /// TOP BAR
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            RichText(
                              text: const TextSpan(
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),

                                children: [
                                  TextSpan(
                                    text: "Let's ",
                                    style: TextStyle(color: Colors.white),
                                  ),

                                  TextSpan(
                                    text: "Cut",
                                    style: TextStyle(color: Color(0xFFD4AF37)),
                                  ),
                                ],
                              ),
                            ),

                            TextButton(
                              onPressed: () {
                                context.go(AppRoutes.loginScreen);
                              },

                              child: const Text(
                                "Skip",

                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: size.height * 0.02),

                        /// PAGEVIEW SECTION
                        SizedBox(
                          height: size.height * 0.68,

                          child: PageView.builder(
                            controller: _pageController,

                            itemCount: onboardingData.length,

                            onPageChanged: (index) {
                              setState(() {
                                currentIndex = index;
                              });
                            },

                            itemBuilder: (context, index) {
                              return Column(
                                children: [
                                  /// ILLUSTRATION
                                  Expanded(
                                    flex: 5,

                                    child: Container(
                                      width: double.infinity,

                                      decoration: BoxDecoration(
                                        color: const Color(0xFF111111),

                                        borderRadius: BorderRadius.circular(28),

                                        border: Border.all(
                                          color: Colors.white.withOpacity(0.06),
                                        ),

                                        boxShadow: [
                                          BoxShadow(
                                            color: const Color(
                                              0xFFD4AF37,
                                            ).withOpacity(0.08),

                                            blurRadius: 40,
                                            spreadRadius: 10,
                                          ),
                                        ],
                                      ),

                                      child: Padding(
                                        padding: const EdgeInsets.all(18),

                                        child: _buildIllustration(index),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 28),

                                  /// TITLE
                                  Text(
                                    onboardingData[index]["title"]!,

                                    textAlign: TextAlign.center,

                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 28,
                                      height: 1.15,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),

                                  const SizedBox(height: 18),

                                  /// SUBTITLE
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),

                                    child: Text(
                                      onboardingData[index]["subtitle"]!,

                                      textAlign: TextAlign.center,

                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.7),
                                        fontSize: 15,
                                        height: 1.5,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 18),

                        /// INDICATOR
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: List.generate(
                            onboardingData.length,

                            (index) => AnimatedContainer(
                              duration: const Duration(milliseconds: 300),

                              margin: const EdgeInsets.symmetric(horizontal: 4),

                              height: 8,

                              width: currentIndex == index ? 28 : 8,

                              decoration: BoxDecoration(
                                color: currentIndex == index
                                    ? const Color(0xFFD4AF37)
                                    : Colors.white24,

                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        /// BUTTON
                        SizedBox(
                          width: double.infinity,
                          height: 56,

                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFD4AF37),

                              foregroundColor: Colors.black,

                              elevation: 0,

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),

                            onPressed: () {
                              if (currentIndex < onboardingData.length - 1) {
                                _pageController.nextPage(
                                  duration: const Duration(milliseconds: 300),

                                  curve: Curves.easeInOut,
                                );
                              } else {
                                context.go(AppRoutes.loginScreen);
                              }
                            },

                            child: Text(
                              currentIndex == onboardingData.length - 1
                                  ? "Get Started"
                                  : "Next",

                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildIllustration(int index) {
    switch (index) {
      case 0:
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Container(
              height: 95,
              width: 95,

              decoration: BoxDecoration(
                color: const Color(0xFFD4AF37),
                borderRadius: BorderRadius.circular(24),
              ),

              child: const Icon(
                Icons.phone_iphone_rounded,
                color: Colors.black,
                size: 50,
              ),
            ),

            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                _miniBox(Icons.content_cut_rounded),
                const SizedBox(width: 16),
                _miniBox(Icons.calendar_month_rounded),
              ],
            ),
          ],
        );

      case 1:
        return Row(
          children: [
            Expanded(child: _queueCard()),

            const SizedBox(width: 16),

            Expanded(child: _scheduledCard()),
          ],
        );

      default:
        return Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),

              decoration: BoxDecoration(
                color: const Color(0xFFD4AF37),
                borderRadius: BorderRadius.circular(18),
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: const [
                  Icon(Icons.calendar_today_rounded, color: Colors.black),

                  Text(
                    "May 2026",

                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  Icon(Icons.access_time_rounded, color: Colors.black),
                ],
              ),
            ),

            const SizedBox(height: 18),

            Expanded(
              child: ListView(
                physics: const NeverScrollableScrollPhysics(),

                children: [
                  _appointmentCard(
                    title: "Premium Cut",
                    date: "Fri, May 9 • 2:00 PM",
                    active: true,
                  ),

                  const SizedBox(height: 14),

                  _appointmentCard(
                    title: "Beard Trim",
                    date: "Mon, May 20 • 4:30 PM",
                  ),

                  const SizedBox(height: 14),

                  _appointmentCard(
                    title: "Full Service",
                    date: "Fri, Jun 6 • 1:00 PM",
                  ),
                ],
              ),
            ),
          ],
        );
    }
  }

  Widget _miniBox(IconData icon) {
    return Container(
      height: 65,
      width: 65,

      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(18),

        border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.4)),
      ),

      child: Icon(icon, color: const Color(0xFFD4AF37), size: 30),
    );
  }

  Widget _queueCard() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),

        border: Border.all(color: Colors.red.withOpacity(0.35)),

        color: Colors.black,
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          const Text(
            "Waiting\nQueue",

            textAlign: TextAlign.center,

            style: TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 22),

          ...List.generate(
            4,
            (index) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),

              child: Container(
                width: 60,
                height: 8,

                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          const Icon(
            Icons.access_time_rounded,
            color: Colors.redAccent,
            size: 38,
          ),
        ],
      ),
    );
  }

  Widget _scheduledCard() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),

        border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.35)),

        color: const Color(0xFF181818),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          const Text(
            "Scheduled",

            style: TextStyle(
              color: Color(0xFFD4AF37),
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 22),

          const Icon(
            Icons.check_circle_outline_rounded,
            color: Color(0xFFD4AF37),
            size: 38,
          ),

          const SizedBox(height: 14),

          Text(
            "No waiting",

            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _appointmentCard({
    required String title,
    required String date,
    bool active = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: active ? Colors.black : const Color(0xFF151515),

        borderRadius: BorderRadius.circular(18),

        border: active
            ? Border.all(color: const Color(0xFFD4AF37).withOpacity(0.5))
            : null,
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                title,

                style: TextStyle(
                  color: active ? Colors.white : Colors.white54,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                date,

                style: TextStyle(
                  color: active ? Colors.white70 : Colors.white38,
                  fontSize: 13,
                ),
              ),
            ],
          ),

          Icon(
            Icons.content_cut_rounded,

            color: active ? const Color(0xFFD4AF37) : Colors.white24,
          ),
        ],
      ),
    );
  }
}
