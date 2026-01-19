import 'package:flutter/material.dart';

class PhysicsAnimationsPage extends StatefulWidget {
  const PhysicsAnimationsPage({super.key});

  @override
  State<PhysicsAnimationsPage> createState() => _PhysicsAnimationsPageState();
}

class _PhysicsAnimationsPageState extends State<PhysicsAnimationsPage>
    with TickerProviderStateMixin {
  late AnimationController _springController;
  late AnimationController _gravityController;
  late AnimationController _bounceController;

  late Animation<double> _springAnimation;
  late Animation<double> _gravityAnimation;
  late Animation<double> _bounceAnimation;

  @override
  void initState() {
    super.initState();

    // Spring Animation
    _springController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _springAnimation = Tween<double>(begin: 0.0, end: 300.0).animate(
      CurvedAnimation(
        parent: _springController,
        curve: Curves.elasticOut,
      ),
    );

    // Gravity Animation
    _gravityController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _gravityAnimation = Tween<double>(begin: 0.0, end: 400.0).animate(
      CurvedAnimation(
        parent: _gravityController,
        curve: Curves.easeIn,
      ),
    );

    // Bounce Animation
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _bounceAnimation = Tween<double>(begin: 0.0, end: 300.0).animate(
      CurvedAnimation(
        parent: _bounceController,
        curve: Curves.bounceOut,
      ),
    );
  }

  @override
  void dispose() {
    _springController.dispose();
    _gravityController.dispose();
    _bounceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Physics-Based Animations'),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Physics-Based Animations',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Animations mô phỏng các hiệu ứng vật lý như spring, gravity, bounce.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '1. Spring Animation',
              'Elastic effect giống lò xo',
              _buildSpringDemo(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '2. Gravity Animation',
              'Hiệu ứng rơi tự do',
              _buildGravityDemo(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '3. Bounce Animation',
              'Hiệu ứng nảy',
              _buildBounceDemo(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String description, Widget demo) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 12),
            demo,
          ],
        ),
      ),
    );
  }

  Widget _buildSpringDemo() {
    return Column(
      children: [
        SizedBox(
          height: 350,
          child: Stack(
            children: [
              AnimatedBuilder(
                animation: _springAnimation,
                builder: (context, child) {
                  return Positioned(
                    left: 0,
                    top: _springAnimation.value,
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.teal,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.teal.withOpacity(0.5),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.auto_awesome, color: Colors.white, size: 40),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () {
            _springController.reset();
            _springController.forward();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
          ),
          child: const Text(
            'Start Spring',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildGravityDemo() {
    return Column(
      children: [
        SizedBox(
          height: 450,
          child: Stack(
            children: [
              // Ground
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 50,
                  color: Colors.brown[300],
                  child: const Center(
                    child: Text(
                      'Ground',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
              // Falling object
              AnimatedBuilder(
                animation: _gravityAnimation,
                builder: (context, child) {
                  return Positioned(
                    left: MediaQuery.of(context).size.width / 2 - 25,
                    top: _gravityAnimation.value,
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.keyboard_arrow_down, color: Colors.white),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () {
            _gravityController.reset();
            _gravityController.forward();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
          ),
          child: const Text(
            'Drop Object',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildBounceDemo() {
    return Column(
      children: [
        SizedBox(
          height: 350,
          child: Stack(
            children: [
              // Bounce surface
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 50,
                  color: Colors.grey[300],
                ),
              ),
              // Bouncing object
              AnimatedBuilder(
                animation: _bounceAnimation,
                builder: (context, child) {
                  return Positioned(
                    left: MediaQuery.of(context).size.width / 2 - 25,
                    bottom: _bounceAnimation.value,
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.sports_basketball, color: Colors.white),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () {
            _bounceController.reset();
            _bounceController.forward();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
          ),
          child: const Text(
            'Bounce Ball',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}
