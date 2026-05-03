import 'package:flutter/material.dart';

class ExplicitAnimationsPage extends StatefulWidget {
  const ExplicitAnimationsPage({super.key});

  @override
  State<ExplicitAnimationsPage> createState() => _ExplicitAnimationsPageState();
}

class _ExplicitAnimationsPageState extends State<ExplicitAnimationsPage> with TickerProviderStateMixin {
  late AnimationController _basicController;
  late Animation<double> _basicAnimation;

  late AnimationController _tweenController;
  late Animation<int> _intTweenAnimation;
  late Animation<Color?> _colorTweenAnimation;

  late AnimationController _curvedController;
  late Animation<double> _curvedAnimation;

  @override
  void initState() {
    super.initState();

    // Basic Animation
    _basicController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _basicAnimation = Tween<double>(begin: 0.0, end: 300.0).animate(_basicController);

    // Tween Animations
    _tweenController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _intTweenAnimation = IntTween(begin: 0, end: 360).animate(_tweenController);
    _colorTweenAnimation = ColorTween(
      begin: Colors.red,
      end: Colors.blue,
    ).animate(_tweenController);

    // Curved Animation
    _curvedController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _curvedAnimation = CurvedAnimation(
      parent: _curvedController,
      curve: Curves.bounceOut,
    ).drive(Tween<double>(begin: 0.0, end: 300.0));
  }

  @override
  void dispose() {
    _basicController.dispose();
    _tweenController.dispose();
    _curvedController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explicit Animations'),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildSection(
              '1. Basic AnimationController',
              'AnimationController với Tween<double>',
              _buildBasicAnimationDemo(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '2. Tween Animations',
              'IntTween và ColorTween',
              _buildTweenAnimationsDemo(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '3. Curved Animation',
              'Animation với custom curves (bounceOut)',
              _buildCurvedAnimationDemo(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '4. AnimatedBuilder',
              'Sử dụng AnimatedBuilder để rebuild khi animation thay đổi',
              _buildAnimatedBuilderDemo(),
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

  Widget _buildBasicAnimationDemo() {
    return Column(
      children: [
        AnimatedBuilder(
          animation: _basicAnimation,
          builder: (context, child) {
            return Container(
              width: _basicAnimation.value,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: Colors.blue,
              ),
              child: const Center(
                child: Text(
                  'Basic Animation',
                  style: TextStyle(color: Colors.white),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                if (_basicController.isAnimating) {
                  _basicController.stop();
                } else if (_basicController.isCompleted) {
                  _basicController.reset();
                } else {
                  _basicController.forward();
                }
              },
              child: const Text('Start/Stop'),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {
                _basicController.reset();
              },
              child: const Text('Reset'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTweenAnimationsDemo() {
    return Column(
      children: [
        AnimatedBuilder(
          animation: _tweenController,
          builder: (context, child) {
            return Transform.rotate(
              angle: _intTweenAnimation.value * 3.14159 / 180,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: _colorTweenAnimation.value,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.star, color: Colors.white, size: 50),
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                if (_tweenController.isAnimating) {
                  _tweenController.stop();
                } else if (_tweenController.isCompleted) {
                  _tweenController.reset();
                } else {
                  _tweenController.forward();
                }
              },
              child: const Text('Animate'),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {
                _tweenController.reset();
              },
              child: const Text('Reset'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCurvedAnimationDemo() {
    return Column(
      children: [
        AnimatedBuilder(
          animation: _curvedAnimation,
          builder: (context, child) {
            return Container(
              width: _curvedAnimation.value,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.purple,
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Center(
                child: Text(
                  'Bounce Effect',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                if (_curvedController.isAnimating) {
                  _curvedController.stop();
                } else if (_curvedController.isCompleted) {
                  _curvedController.reset();
                } else {
                  _curvedController.forward();
                }
              },
              child: const Text('Bounce'),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {
                _curvedController.reset();
              },
              child: const Text('Reset'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAnimatedBuilderDemo() {
    return Column(
      children: [
        Text(
          'AnimatedBuilder giúp rebuild chỉ phần widget cần thiết khi animation thay đổi',
          style: TextStyle(fontSize: 14, color: Colors.grey[700]),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text(
            'Sử dụng AnimatedBuilder trong các ví dụ trên!',
            style: TextStyle(fontSize: 12),
          ),
        ),
      ],
    );
  }
}
