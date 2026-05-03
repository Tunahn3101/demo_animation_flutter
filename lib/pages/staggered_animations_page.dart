import 'package:flutter/material.dart';

class StaggeredAnimationsPage extends StatefulWidget {
  const StaggeredAnimationsPage({super.key});

  @override
  State<StaggeredAnimationsPage> createState() => _StaggeredAnimationsPageState();
}

class _StaggeredAnimationsPageState extends State<StaggeredAnimationsPage> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;

  bool _isPlayingFade = false;
  bool _isPlayingSlide = false;
  bool _isPlayingScale = false;

  late List<Animation<double>> _fadeAnimations;
  late List<Animation<Offset>> _slideAnimations;
  late List<Animation<double>> _scaleAnimations;

  @override
  void initState() {
    super.initState();
    const duration = Duration(milliseconds: 2000);

    _fadeController = AnimationController(duration: duration, vsync: this);
    _slideController = AnimationController(duration: duration, vsync: this);
    _scaleController = AnimationController(duration: duration, vsync: this);

    // Tạo các animations cho 5 items (mỗi phần dùng controller riêng)
    _fadeAnimations = List.generate(5, (index) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _fadeController,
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
        begin: const Offset(-2, 0),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _slideController,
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
          parent: _scaleController,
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
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  void _toggleAnimation() {
    // kept for compatibility; not used in new UI
  }

  void _toggleFade() {
    if (_isPlayingFade) {
      _fadeController.reverse();
    } else {
      _fadeController.forward();
    }
    setState(() {
      _isPlayingFade = !_isPlayingFade;
    });
  }

  void _toggleSlide() {
    if (_isPlayingSlide) {
      _slideController.reverse();
    } else {
      _slideController.forward();
    }
    setState(() {
      _isPlayingSlide = !_isPlayingSlide;
    });
  }

  void _toggleScale() {
    if (_isPlayingScale) {
      _scaleController.reverse();
    } else {
      _scaleController.forward();
    }
    setState(() {
      _isPlayingScale = !_isPlayingScale;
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
            const SizedBox.shrink(),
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
      children: [
        Column(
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
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: _toggleFade,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
          ),
          child: Text(
            _isPlayingFade ? 'Reverse Fade' : 'Start Fade',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildSlideStaggeredList() {
    return Column(
      children: [
        Column(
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
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: _toggleSlide,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
          ),
          child: Text(
            _isPlayingSlide ? 'Reverse Slide' : 'Start Slide',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildScaleStaggeredList() {
    return Column(
      children: [
        Column(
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
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: _toggleScale,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purple,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
          ),
          child: Text(
            _isPlayingScale ? 'Reverse Scale' : 'Start Scale',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}
