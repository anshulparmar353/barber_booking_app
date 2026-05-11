import 'package:barber_booking_app/core/routes/app_go_router.dart'
    show AppRoutes;
import 'package:barber_booking_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:barber_booking_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:barber_booking_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CustomerDashboardPage extends StatefulWidget {
  const CustomerDashboardPage({super.key});

  @override
  State<CustomerDashboardPage> createState() => _CustomerDashboardPageState();
}

class _CustomerDashboardPageState extends State<CustomerDashboardPage> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    CustomerHomePage(),
    ExploreShopsPage(),
    CustomerBookingsPage(),
    CustomerProfilePage(),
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

            BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Explore'),

            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month),
              label: 'Bookings',
            ),

            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

class CustomerHomePage extends StatelessWidget {
  const CustomerHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Customer Home',
        style: TextStyle(color: Colors.white, fontSize: 22),
      ),
    );
  }
}

class ExploreShopsPage extends StatelessWidget {
  const ExploreShopsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Explore Shops',
        style: TextStyle(color: Colors.white, fontSize: 22),
      ),
    );
  }
}

class CustomerBookingsPage extends StatelessWidget {
  const CustomerBookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Bookings',
        style: TextStyle(color: Colors.white, fontSize: 22),
      ),
    );
  }
}

class CustomerProfilePage extends StatelessWidget {
  const CustomerProfilePage({super.key});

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
