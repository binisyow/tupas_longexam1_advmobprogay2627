import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:tupas_mobprog/screens/signin_screen.dart';
import 'package:tupas_mobprog/screens/home_screen.dart';
import 'models/user.dart';
import 'providers/theme_provider.dart';
import 'services/user_service.dart';

void main() {
  runApp(FacebookReplication(themeProvider: ThemeProvider()));
}

class FacebookReplication extends StatefulWidget {
  const FacebookReplication({super.key, required this.themeProvider});

  final ThemeProvider themeProvider;

  @override
  State<FacebookReplication> createState() => _FacebookReplicationState();
}

class _FacebookReplicationState extends State<FacebookReplication> {
  @override
  void initState() {
    super.initState();
    widget.themeProvider.load();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.themeProvider,
      builder: (context, child) => ScreenUtilInit(
        designSize: const Size(412, 715),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, __) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Facebook Replication',
            themeMode: widget.themeProvider.themeMode,
            theme: ThemeData.light(useMaterial3: true),
            darkTheme: ThemeData.dark(useMaterial3: true),
            initialRoute: '/splash',

            /// STATIC ROUTES (NO ARGUMENTS)
            routes: {
              '/splash': (context) => const SplashScreen(),
              '/signin': (context) => const SigninScreen(),
            },

            /// DYNAMIC ROUTES (WITH ARGUMENTS)
            onGenerateRoute: (settings) {
              if (settings.name == '/home') {
                final user = settings.arguments as User;

                return MaterialPageRoute(
                  builder: (context) => HomeScreen(
                    user: user,
                    themeProvider: widget.themeProvider,
                  ),
                );
              }
              return null;
            },
          );
        },
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _openApp();
  }

  Future<void> _openApp() async {
    final results = await Future.wait<Object?>([
      UserService().currentUser(),
      Future<void>.delayed(const Duration(seconds: 3)),
    ]);
    final user = results.first as User?;
    if (!mounted) return;
    Navigator.pushReplacementNamed(
      context,
      user == null ? '/signin' : '/home',
      arguments: user,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/logo.png', height: 120.h),
            SizedBox(height: 32.h),
            const CupertinoActivityIndicator(radius: 20),
          ],
        ),
      ),
    );
  }
}
