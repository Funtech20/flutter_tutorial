import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class StackScreen extends StatefulWidget {
  const StackScreen({super.key});

  @override
  State<StackScreen> createState() => _StackScreenState();
}

class _StackScreenState extends State<StackScreen> {
  // varaible for counting
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('Stack'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Column(
        children: [
          //Profile section
          Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                height: 150,
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 145, 183, 214),
                  image: DecorationImage(
                    image: AssetImage('images/bg2.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: -60,
                left: 20,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    image: const DecorationImage(
                      image: AssetImage('images/ima1.png'),
                      fit: BoxFit.cover,
                    ),
                    color: const Color.fromARGB(255, 149, 143, 143),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                  ),
                ),
              ),
              //open icon
              Positioned(
                bottom: -60,
                left: 100,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                  ),
                  child: Icon(Iconsax.edit, size: 25, color: Colors.white),
                ),
              ),
              // Profile details
              Positioned(
                bottom: -60,
                left: 160,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'John Doe',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'john.doe@example.com',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 80), // Clearance below the overlapping profile
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24.0,
                    vertical: 32.0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: Colors.blue.withValues(alpha: 0.12),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withValues(alpha: 0.08),
                        blurRadius: 24,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Iconsax.activity,
                              size: 16,
                              color: Colors.blue,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'COUNTER',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.4,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        transitionBuilder: (child, animation) {
                          return ScaleTransition(
                            scale: animation,
                            child: FadeTransition(
                              opacity: animation,
                              child: child,
                            ),
                          );
                        },
                        child: Text(
                          '$_counter',
                          key: ValueKey<int>(_counter),
                          style: const TextStyle(
                            fontSize: 88,
                            fontWeight: FontWeight.w800,
                            height: 1.0,
                            color: Color(0xFF1E293B),
                            fontFeatures: [FontFeature.tabularFigures()],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _counter == 0
                            ? 'Tap + to start counting'
                            : 'Current count value',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24.0, 8.0, 24.0, 24.0),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 12.0,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    FloatingActionButton(
                      heroTag: 'decrement_fab',
                      onPressed: _counter > 0 ? _decrementCounter : null,
                      elevation: _counter > 0 ? 2 : 0,
                      backgroundColor: _counter > 0
                          ? const Color(0xFFF1F5F9)
                          : Colors.grey[100],
                      foregroundColor: _counter > 0
                          ? const Color(0xFF1E293B)
                          : Colors.grey[400],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(Iconsax.minus),
                    ),
                    FloatingActionButton.small(
                      heroTag: 'reset_fab',
                      onPressed: _counter > 0 ? _resetCounter : null,
                      elevation: 0,
                      backgroundColor: _counter > 0
                          ? Colors.blue.withValues(alpha: 0.1)
                          : Colors.grey[100],
                      foregroundColor: _counter > 0
                          ? Colors.blue
                          : Colors.grey[400],
                      shape: const CircleBorder(),
                      tooltip: 'Reset',
                      child: const Icon(Iconsax.refresh, size: 18),
                    ),
                    FloatingActionButton.extended(
                      heroTag: 'increment_fab',
                      onPressed: _incrementCounter,
                      elevation: 3,
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      icon: const Icon(Iconsax.add),
                      label: const Text(
                        'Add',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ), // setting section
        ],
      ),
    );
  }

  //function for incrementing the counter
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  //function for decrementing the counter
  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  //function for resetting the counter
  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }
}
