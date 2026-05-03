import 'package:flutter/material.dart';

class ImplicitAnimationsPage extends StatefulWidget {
  const ImplicitAnimationsPage({super.key});

  @override
  State<ImplicitAnimationsPage> createState() => _ImplicitAnimationsPageState();
}

class _ImplicitAnimationsPageState extends State<ImplicitAnimationsPage> {
  bool _animatedContainerExpanded = false;
  bool _animatedOpacityVisible = true;
  double _animatedPositionedX = 50;
  double _animatedPositionedY = 50;
  EdgeInsets _animatedPadding = const EdgeInsets.all(20);
  Alignment _animatedAlign = Alignment.center;
  bool _animatedSwitcherFlag = true;
  int _animatedCrossFadeIndex = 0;
  double _animatedRotation = 0;
  double _animatedScale = 1.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Implicit Animations'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildSection(
              '1. AnimatedContainer',
              'Thay đổi properties của Container một cách mượt mà',
              _buildAnimatedContainerDemo(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '2. AnimatedOpacity',
              'Fade in/out animation',
              _buildAnimatedOpacityDemo(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '3. AnimatedPositioned',
              'Di chuyển widget trong Stack',
              _buildAnimatedPositionedDemo(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '4. AnimatedPadding',
              'Thay đổi padding với animation',
              _buildAnimatedPaddingDemo(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '5. AnimatedAlign',
              'Thay đổi alignment với animation',
              _buildAnimatedAlignDemo(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '6. AnimatedSwitcher',
              'Chuyển đổi giữa các widget',
              _buildAnimatedSwitcherDemo(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '7. AnimatedCrossFade',
              'Cross-fade giữa 2 widget',
              _buildAnimatedCrossFadeDemo(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '8. AnimatedRotation',
              'Xoay widget với animation',
              _buildAnimatedRotationDemo(),
            ),
            const SizedBox(height: 24),
            _buildSection(
              '9. AnimatedScale',
              'Scale widget với animation',
              _buildAnimatedScaleDemo(),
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

  Widget _buildAnimatedContainerDemo() {
    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
          width: _animatedContainerExpanded ? 200 : 100,
          height: _animatedContainerExpanded ? 200 : 100,
          decoration: BoxDecoration(
            color: _animatedContainerExpanded ? Colors.blue : Colors.red,
            borderRadius: BorderRadius.circular(_animatedContainerExpanded ? 50 : 10),
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _animatedContainerExpanded = !_animatedContainerExpanded;
            });
          },
          child: const Text('Toggle Size & Color'),
        ),
      ],
    );
  }

  Widget _buildAnimatedOpacityDemo() {
    return Column(
      children: [
        AnimatedOpacity(
          opacity: _animatedOpacityVisible ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 500),
          child: Container(
            width: 100,
            height: 100,
            color: Colors.orange,
            child: const Icon(Icons.star, color: Colors.white, size: 50),
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _animatedOpacityVisible = !_animatedOpacityVisible;
            });
          },
          child: const Text('Toggle Opacity'),
        ),
      ],
    );
  }

  Widget _buildAnimatedPositionedDemo() {
    return Column(
      children: [
        SizedBox(
          height: 200,
          child: Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                left: _animatedPositionedX,
                top: _animatedPositionedY,
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(
                    color: Colors.purple,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (_animatedPositionedX == 50 && _animatedPositionedY == 50) {
                    _animatedPositionedX = 10;
                    _animatedPositionedY = 10;
                  } else {
                    _animatedPositionedX = 50;
                    _animatedPositionedY = 50;
                  }
                });
              },
              child: const Text('Move'),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _animatedPositionedX = 50;
                  _animatedPositionedY = 50;
                });
              },
              child: const Text('Reset'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAnimatedPaddingDemo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedPadding(
          padding: _animatedPadding,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
          child: Container(
            width: 100,
            height: 100,
            color: Colors.green,
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _animatedPadding = _animatedPadding == const EdgeInsets.symmetric(horizontal: 20)
                  ? const EdgeInsets.symmetric(horizontal: 50)
                  : const EdgeInsets.symmetric(horizontal: 20);
            });
          },
          child: const Text('Toggle Padding'),
        ),
      ],
    );
  }

  Widget _buildAnimatedAlignDemo() {
    return Column(
      children: [
        SizedBox(
          height: 200,
          child: Container(
            color: Colors.grey[200],
            child: AnimatedAlign(
              alignment: _animatedAlign,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              child: Container(
                width: 60,
                height: 60,
                color: Colors.teal,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (_animatedAlign == Alignment.center) {
                    _animatedAlign = Alignment.topLeft;
                  } else if (_animatedAlign == Alignment.topLeft) {
                    _animatedAlign = Alignment.bottomRight;
                  } else if (_animatedAlign == Alignment.bottomRight) {
                    _animatedAlign = Alignment.centerRight;
                  } else {
                    _animatedAlign = Alignment.center;
                  }
                });
              },
              child: const Text('Change Align'),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _animatedAlign = Alignment.center;
                });
              },
              child: const Text('Reset'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAnimatedSwitcherDemo() {
    return Column(
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return ScaleTransition(scale: animation, child: child);
          },
          child: Container(
            key: ValueKey<bool>(_animatedSwitcherFlag),
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: _animatedSwitcherFlag ? Colors.red : Colors.blue,
            ),
            child: Icon(
              _animatedSwitcherFlag ? Icons.favorite : Icons.star,
              color: Colors.white,
              size: 50,
            ),
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _animatedSwitcherFlag = !_animatedSwitcherFlag;
            });
          },
          child: const Text('Switch Widget'),
        ),
      ],
    );
  }

  Widget _buildAnimatedCrossFadeDemo() {
    return Column(
      children: [
        AnimatedCrossFade(
          duration: const Duration(milliseconds: 500),
          firstChild: Container(
            width: 150,
            height: 100,
            color: Colors.indigo,
            child: const Center(
              child: Text('Widget 1', style: TextStyle(color: Colors.white)),
            ),
          ),
          secondChild: Container(
            width: 150,
            height: 100,
            color: Colors.cyan,
            child: const Center(
              child: Text('Widget 2', style: TextStyle(color: Colors.white)),
            ),
          ),
          crossFadeState: _animatedCrossFadeIndex == 0 ? CrossFadeState.showFirst : CrossFadeState.showSecond,
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _animatedCrossFadeIndex = (_animatedCrossFadeIndex + 1) % 2;
            });
          },
          child: const Text('Cross Fade'),
        ),
      ],
    );
  }

  Widget _buildAnimatedRotationDemo() {
    return Column(
      children: [
        AnimatedRotation(
          turns: _animatedRotation,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.pink,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.arrow_forward, color: Colors.white, size: 50),
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _animatedRotation += 0.25; // 90 degrees
            });
          },
          child: const Text('Rotate 90°'),
        ),
      ],
    );
  }

  Widget _buildAnimatedScaleDemo() {
    return Column(
      children: [
        AnimatedScale(
          scale: _animatedScale,
          duration: const Duration(milliseconds: 1000),
          curve: Curves.elasticOut,
          child: Container(
            width: 100,
            height: 100,
            decoration: const BoxDecoration(
              color: Colors.amber,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.radio_button_checked, color: Colors.white, size: 50),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _animatedScale = 0.5;
                });
              },
              child: const Text('Scale Down'),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _animatedScale = 1.1;
                });
              },
              child: const Text('Scale Up'),
            ),
          ],
        ),
      ],
    );
  }
}
