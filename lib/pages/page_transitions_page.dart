import 'package:flutter/material.dart';

class PageTransitionsPage extends StatelessWidget {
  const PageTransitionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page Transitions'),
        backgroundColor: Colors.purple,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildTransitionCard(
            context,
            title: '1. Slide Transition',
            description: 'Slide từ phải sang trái',
            transition: PageTransitions.slide,
            color: Colors.blue,
          ),
          const SizedBox(height: 12),
          _buildTransitionCard(
            context,
            title: '2. Fade Transition',
            description: 'Fade in/out transition',
            transition: PageTransitions.fade,
            color: Colors.green,
          ),
          const SizedBox(height: 12),
          _buildTransitionCard(
            context,
            title: '3. Scale Transition',
            description: 'Scale từ center',
            transition: PageTransitions.scale,
            color: Colors.orange,
          ),
          const SizedBox(height: 12),
          _buildTransitionCard(
            context,
            title: '4. Rotation Transition',
            description: 'Xoay khi transition',
            transition: PageTransitions.rotation,
            color: Colors.red,
          ),
          const SizedBox(height: 12),
          _buildTransitionCard(
            context,
            title: '5. Combined Transition',
            description: 'Kết hợp fade + scale',
            transition: PageTransitions.combined,
            color: Colors.teal,
          ),
        ],
      ),
    );
  }

  Widget _buildTransitionCard(
    BuildContext context, {
    required String title,
    required String description,
    required PageTransitions transition,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(Icons.swap_horiz, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            _buildPageRoute(transition),
          );
        },
      ),
    );
  }

  PageRouteBuilder _buildPageRoute(PageTransitions transition) {
    switch (transition) {
      case PageTransitions.slide:
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const TransitionDetailPage(title: 'Slide Transition', color: Colors.blue),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            const curve = Curves.ease;

            var tween = Tween(begin: begin, end: end).chain(
              CurveTween(curve: curve),
            );

            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
        );

      case PageTransitions.fade:
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const TransitionDetailPage(title: 'Fade Transition', color: Colors.green),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        );

      case PageTransitions.scale:
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const TransitionDetailPage(title: 'Scale Transition', color: Colors.orange),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return ScaleTransition(
              scale: animation,
              child: child,
            );
          },
        );

      case PageTransitions.rotation:
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const TransitionDetailPage(title: 'Rotation Transition', color: Colors.red),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return RotationTransition(
              turns: animation,
              child: child,
            );
          },
        );

      case PageTransitions.combined:
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const TransitionDetailPage(title: 'Combined Transition', color: Colors.teal),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: animation,
                child: child,
              ),
            );
          },
        );
    }
  }
}

enum PageTransitions {
  slide,
  fade,
  scale,
  rotation,
  combined,
}

class TransitionDetailPage extends StatelessWidget {
  final String title;
  final Color color;

  const TransitionDetailPage({
    super.key,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: color,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle,
              size: 100,
              color: color,
            ),
            const SizedBox(height: 24),
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                'Đây là custom page transition được tạo bằng PageRouteBuilder với transitionsBuilder.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
              child: const Text(
                'Go Back',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
