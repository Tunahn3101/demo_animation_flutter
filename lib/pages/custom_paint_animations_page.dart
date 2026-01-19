import 'package:flutter/material.dart';
import 'dart:math' as math;

class CustomPaintAnimationsPage extends StatefulWidget {
  const CustomPaintAnimationsPage({super.key});

  @override
  State<CustomPaintAnimationsPage> createState() => _CustomPaintAnimationsPageState();
}

class _CustomPaintAnimationsPageState extends State<CustomPaintAnimationsPage>
    with TickerProviderStateMixin {
  late AnimationController _rotatingCircleController;
  late AnimationController _pulsingCircleController;
  late AnimationController _loadingSpinnerController;

  @override
  void initState() {
    super.initState();

    _rotatingCircleController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();

    _pulsingCircleController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _loadingSpinnerController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _rotatingCircleController.dispose();
    _pulsingCircleController.dispose();
    _loadingSpinnerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Custom Paint Animations'),
        backgroundColor: Colors.pink,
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
                      'Custom Paint Animations',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Sử dụng CustomPainter để vẽ animations tự định nghĩa.',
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
              '1. Rotating Circle',
              'Vòng tròn xoay liên tục',
              _buildRotatingCircleDemo(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '2. Pulsing Circle',
              'Vòng tròn co giãn (pulse)',
              _buildPulsingCircleDemo(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '3. Loading Spinner',
              'Spinner loading animation',
              _buildLoadingSpinnerDemo(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '4. Wave Animation',
              'Sóng chuyển động',
              _buildWaveAnimationDemo(),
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

  Widget _buildRotatingCircleDemo() {
    return SizedBox(
      height: 200,
      child: AnimatedBuilder(
        animation: _rotatingCircleController,
        builder: (context, child) {
          return CustomPaint(
            painter: RotatingCirclePainter(_rotatingCircleController.value),
            size: const Size(200, 200),
          );
        },
      ),
    );
  }

  Widget _buildPulsingCircleDemo() {
    return SizedBox(
      height: 200,
      child: AnimatedBuilder(
        animation: _pulsingCircleController,
        builder: (context, child) {
          return CustomPaint(
            painter: PulsingCirclePainter(_pulsingCircleController.value),
            size: const Size(200, 200),
          );
        },
      ),
    );
  }

  Widget _buildLoadingSpinnerDemo() {
    return SizedBox(
      height: 200,
      child: AnimatedBuilder(
        animation: _loadingSpinnerController,
        builder: (context, child) {
          return CustomPaint(
            painter: LoadingSpinnerPainter(_loadingSpinnerController.value),
            size: const Size(200, 200),
          );
        },
      ),
    );
  }

  Widget _buildWaveAnimationDemo() {
    return SizedBox(
      height: 200,
      child: AnimatedBuilder(
        animation: _loadingSpinnerController,
        builder: (context, child) {
          return CustomPaint(
            painter: WavePainter(_loadingSpinnerController.value),
            size: const Size(double.infinity, 200),
          );
        },
      ),
    );
  }
}

// Custom Painter cho Rotating Circle
class RotatingCirclePainter extends CustomPainter {
  final double rotation;

  RotatingCirclePainter(this.rotation);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 20;

    final paint = Paint()
      ..color = Colors.pink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;

    // Vẽ các vòng tròn xoay
    for (int i = 0; i < 3; i++) {
      final angle = (rotation * 2 * math.pi) + (i * 2 * math.pi / 3);
      final x = center.dx + math.cos(angle) * (radius - 20);
      final y = center.dy + math.sin(angle) * (radius - 20);

      canvas.drawCircle(Offset(x, y), 15, paint..color = Colors.pink.withOpacity(0.7 - i * 0.2));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// Custom Painter cho Pulsing Circle
class PulsingCirclePainter extends CustomPainter {
  final double scale;

  PulsingCirclePainter(this.scale);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final baseRadius = (size.width / 2 - 20) * scale;

    final paint = Paint()
      ..color = Colors.pink.withOpacity(1 - scale * 0.5)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, baseRadius, paint);

    // Vẽ thêm các vòng tròn đồng tâm
    for (int i = 1; i < 3; i++) {
      final opacity = (1 - scale * 0.5) - (i * 0.2);
      if (opacity > 0) {
        canvas.drawCircle(
          center,
          baseRadius + (i * 20),
          paint..color = Colors.pink.withOpacity(opacity),
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// Custom Painter cho Loading Spinner
class LoadingSpinnerPainter extends CustomPainter {
  final double progress;

  LoadingSpinnerPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 30;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;

    // Vẽ spinner với gradient opacity
    for (int i = 0; i < 12; i++) {
      final angle = (progress * 2 * math.pi) + (i * math.pi / 6);
      final opacity = (i / 12);
      final startAngle = angle;
      final sweepAngle = math.pi / 6;

      paint.color = Colors.pink.withOpacity(opacity);
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// Custom Painter cho Wave Animation
class WavePainter extends CustomPainter {
  final double progress;

  WavePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.pink
      ..style = PaintingStyle.fill;

    final path = Path();
    final waveHeight = 30.0;
    final waveLength = size.width / 2;

    path.moveTo(0, size.height / 2);

    for (double x = 0; x <= size.width; x++) {
      final y =
          size.height / 2 + waveHeight * math.sin((x / waveLength + progress * 2) * 2 * math.pi);
      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
