import 'package:barber_booking_app/core/routes/app_go_router.dart'
    show AppRoutes;
import 'package:barber_booking_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:barber_booking_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:barber_booking_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class BarberDashboardPage extends StatefulWidget {
  const BarberDashboardPage({super.key});

  @override
  State<BarberDashboardPage> createState() => _BarberDashboardPageState();
}

class _BarberDashboardPageState extends State<BarberDashboardPage> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    BarberHomePage(),
    BarberAppointmentsPage(),
    BarberServicesPage(),
    BarberProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthInitial) {
          context.go(AppRoutes.loginScreen);
        }
      },

      child: Scaffold(
        backgroundColor: Colors.black,

        body: IndexedStack(index: currentIndex, children: pages),

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentIndex,

          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },

          backgroundColor: Colors.black,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,

          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),

            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month),
              label: 'Appointments',
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.design_services),
              label: 'Services',
            ),

            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

class BarberHomePage extends StatelessWidget {
  const BarberHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Barber Home',
        style: TextStyle(color: Colors.white, fontSize: 22),
      ),
    );
  }
}

class BarberAppointmentsPage extends StatelessWidget {
  const BarberAppointmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Appointments',
        style: TextStyle(color: Colors.white, fontSize: 22),
      ),
    );
  }
}

class BarberServicesPage extends StatelessWidget {
  const BarberServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Services',
        style: TextStyle(color: Colors.white, fontSize: 22),
      ),
    );
  }
}

class BarberProfilePage extends StatelessWidget {
  const BarberProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: () {
          context.read<AuthBloc>().add(LogoutEvent());
        },

        child: const Text(
          "Logout",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
