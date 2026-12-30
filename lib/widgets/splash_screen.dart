import 'dart:async';

// import 'package:flutter_hw/app.dart';
import 'package:material_ui/material_ui.dart';

// Main Method()
void main() {
  runApp(const MyApp());
}

// Run App Screen
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}

// Home Screen
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Simple Snack Bar
  void simpleSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Hello! This is a simple SnackBar')),
    );
  }

  // 2. SUCCESS SNACKBAR
  void successSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.green,
        content: const Text('Data saved successfully!'),
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: 'OK',
          textColor: Colors.white,
          onPressed: () {},
        ),
      ),
    );
  }

  // 3. Dialog Box
  void simpleDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Hello!'),
          content: const Text('This is a simple dialog box.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  // Confirm Dialog Box
  void confirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Item?'),
          content: const Text('Are you sure you want to delete this item?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Item deleted!'),
                    backgroundColor: Colors.red,
                  ),
                );
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget button(String title, Color color, VoidCallback onPressed) {
      return SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.all(15),
            ),
            child: Text(title),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '1. SnackBar / Toast Examples',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            button(
              'Simple SnackBar',
              Colors.deepPurple,
              () => simpleSnackBar(context),
            ),

            const SizedBox(height: 5),
            button(
              'Simple SnackBar',
              Colors.orange,
              () => successSnackBar(context),
            ),

            const SizedBox(height: 5),
            button(
              'Simple SnackBar',
              Colors.deepOrange,
              () => simpleSnackBar(context),
            ),

            const SizedBox(height: 5),
            button(
              'Simple SnackBar',
              Colors.red,
              () => simpleSnackBar(context),
            ),

            const SizedBox(height: 20),
            const Text(
              '1. Dialog Examples',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            button(
              'Simple Dialog Box',
              Colors.green,
              () => simpleDialog(context),
            ),

            const SizedBox(height: 5),
            button(
              'Simple Dialog Box',
              Colors.yellow,
              () => confirmationDialog(context),
            ),
          ],
        ),
      ),
    );
  }
}

// Splash Screen

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  static const Color forestGreen = Color(0xFF153D32);
  static const Color ivory = Color(0xFFF8F5EC);
  static const Color sand = Color(0xFFD9B982);

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _scaleAnimation = Tween<double>(
      begin: 0.75,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    _controller.forward();

    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: forestGreen,
      body: Stack(
        children: [
          // Background decorative circles
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.035),
              ),
            ),
          ),

          Positioned(
            bottom: -130,
            left: -100,
            child: Container(
              width: 320,
              height: 320,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: sand.withValues(alpha: 0.07),
              ),
            ),
          ),

          // Main content
          Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // App Icon
                    Container(
                      width: 112,
                      height: 112,
                      decoration: BoxDecoration(
                        color: ivory,
                        borderRadius: BorderRadius.circular(32),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.18),
                            blurRadius: 30,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.explore_rounded,
                        size: 65,
                        color: forestGreen,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // App Name
                    const Text(
                      'TREVIA',
                      style: TextStyle(
                        color: ivory,
                        fontSize: 38,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 7,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Tagline
                    const Text(
                      'DISCOVER  •  EXPLORE  •  EXPERIENCE',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: sand,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 2,
                      ),
                    ),

                    const SizedBox(height: 18),

                    Container(
                      width: 45,
                      height: 2,
                      decoration: BoxDecoration(
                        color: sand,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Your journey begins here.',
                      style: TextStyle(
                        color: ivory,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bottom loading indicator
          Positioned(
            bottom: 55,
            left: 0,
            right: 0,
            child: Column(
              children: [
                const SizedBox(
                  width: 28,
                  height: 28,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: sand,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'PREPARING YOUR JOURNEY',
                  style: TextStyle(
                    color: ivory.withValues(alpha: 0.65),
                    fontSize: 10,
                    letterSpacing: 2,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
