import 'package:flutter/material.dart';
import 'pages/implicit_animations_page.dart';
import 'pages/explicit_animations_page.dart';
import 'pages/hero_animations_page.dart';
import 'pages/page_transitions_page.dart';
import 'pages/staggered_animations_page.dart';
import 'pages/physics_animations_page.dart';
import 'pages/custom_paint_animations_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Animation Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const AnimationMenuPage(),
    );
  }
}

class AnimationMenuPage extends StatelessWidget {
  const AnimationMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Animation Demo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildMenuItem(
            context,
            title: '1. Implicit Animations',
            subtitle: 'AnimatedContainer, AnimatedOpacity, AnimatedPositioned...',
            icon: Icons.auto_awesome,
            color: Colors.blue,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ImplicitAnimationsPage(),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          _buildMenuItem(
            context,
            title: '2. Explicit Animations',
            subtitle: 'AnimationController, Tween, CurvedAnimation',
            icon: Icons.settings,
            color: Colors.green,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ExplicitAnimationsPage(),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          _buildMenuItem(
            context,
            title: '3. Hero Animations',
            subtitle: 'Shared element transitions giữa các màn hình',
            icon: Icons.flight_takeoff,
            color: Colors.orange,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HeroAnimationsPage(),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          _buildMenuItem(
            context,
            title: '4. Page Transitions',
            subtitle: 'Custom page transitions với PageRouteBuilder',
            icon: Icons.swap_horiz,
            color: Colors.purple,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PageTransitionsPage(),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          _buildMenuItem(
            context,
            title: '5. Staggered Animations',
            subtitle: 'Animations tuần tự cho nhiều widgets',
            icon: Icons.animation,
            color: Colors.red,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const StaggeredAnimationsPage(),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          _buildMenuItem(
            context,
            title: '6. Physics-Based Animations',
            subtitle: 'SpringSimulation, FrictionSimulation',
            icon: Icons.waves,
            color: Colors.teal,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PhysicsAnimationsPage(),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          _buildMenuItem(
            context,
            title: '7. Custom Paint Animations',
            subtitle: 'CustomPainter với animations tự vẽ',
            icon: Icons.brush,
            color: Colors.pink,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CustomPaintAnimationsPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
