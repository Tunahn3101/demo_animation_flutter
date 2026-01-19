import 'package:flutter/material.dart';

class StaggeredAnimationsPage extends StatefulWidget {
  const StaggeredAnimationsPage({super.key});

  @override
  State<StaggeredAnimationsPage> createState() => _StaggeredAnimationsPageState();
}

class _StaggeredAnimationsPageState extends State<StaggeredAnimationsPage>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  bool _isPlaying = false;

  late List<Animation<double>> _fadeAnimations;
  late List<Animation<Offset>> _slideAnimations;
  late List<Animation<double>> _scaleAnimations;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    // Tạo các animations cho 5 items
    _fadeAnimations = List.generate(5, (index) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            index * 0.1,
            0.5 + (index * 0.1),
            curve: Curves.easeOut,
          ),
        ),
      );
    });

    _slideAnimations = List.generate(5, (index) {
      return Tween<Offset>(
        begin: const Offset(-1, 0),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            index * 0.1,
            0.5 + (index * 0.1),
            curve: Curves.easeOut,
          ),
        ),
      );
    });

    _scaleAnimations = List.generate(5, (index) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            index * 0.1,
            0.5 + (index * 0.1),
            curve: Curves.elasticOut,
          ),
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleAnimation() {
    if (_isPlaying) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Staggered Animations'),
        backgroundColor: Colors.red,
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
                      'Staggered Animations',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Animations tuần tự - mỗi widget animate theo thứ tự với delay khác nhau.',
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
              'Fade In Staggered',
              _buildFadeStaggeredList(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              'Slide In Staggered',
              _buildSlideStaggeredList(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              'Scale In Staggered',
              _buildScaleStaggeredList(),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _toggleAnimation,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(
                _isPlaying ? 'Reverse Animation' : 'Start Animation',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, Widget content) {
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
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            content,
          ],
        ),
      ),
    );
  }

  Widget _buildFadeStaggeredList() {
    return Column(
      children: List.generate(5, (index) {
        return AnimatedBuilder(
          animation: _fadeAnimations[index],
          builder: (context, child) {
            return Opacity(
              opacity: _fadeAnimations[index].value,
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.circle,
                      color: Colors.blue,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Text('Item ${index + 1} - Fade In'),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _buildSlideStaggeredList() {
    return Column(
      children: List.generate(5, (index) {
        return AnimatedBuilder(
          animation: _slideAnimations[index],
          builder: (context, child) {
            return SlideTransition(
              position: _slideAnimations[index],
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.arrow_forward,
                      color: Colors.green,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Text('Item ${index + 1} - Slide In'),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _buildScaleStaggeredList() {
    return Column(
      children: List.generate(5, (index) {
        return AnimatedBuilder(
          animation: _scaleAnimations[index],
          builder: (context, child) {
            return ScaleTransition(
              scale: _scaleAnimations[index],
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.purple.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.expand,
                      color: Colors.purple,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Text('Item ${index + 1} - Scale In'),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
