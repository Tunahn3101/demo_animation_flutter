import 'package:flutter/material.dart';

class HeroAnimationsPage extends StatelessWidget {
  const HeroAnimationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hero Animations'),
        backgroundColor: Colors.orange,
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
                      'Hero Animation',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Hero animation tạo shared element transition giữa 2 màn hình. Click vào các widget bên dưới để xem hiệu ứng!',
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
            _buildHeroCard(
              context,
              heroTag: 'hero1',
              color: Colors.blue,
              title: 'Blue Card Hero',
              icon: Icons.photo,
            ),
            const SizedBox(height: 16),
            _buildHeroCard(
              context,
              heroTag: 'hero2',
              color: Colors.red,
              title: 'Red Card Hero',
              icon: Icons.favorite,
            ),
            const SizedBox(height: 16),
            _buildHeroCard(
              context,
              heroTag: 'hero3',
              color: Colors.green,
              title: 'Green Circle Hero',
              icon: Icons.circle,
              isCircle: true,
            ),
            const SizedBox(height: 16),
            _buildHeroCard(
              context,
              heroTag: 'hero4',
              color: Colors.purple,
              title: 'Purple Icon Hero',
              icon: Icons.star,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroCard(
    BuildContext context, {
    required String heroTag,
    required Color color,
    required String title,
    required IconData icon,
    bool isCircle = false,
  }) {
    return Card(
      elevation: 2,
      child: ListTile(
        leading: Hero(
          tag: heroTag,
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color,
              shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
              borderRadius: isCircle ? null : BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.white),
          ),
        ),
        title: Text(title),
        subtitle: const Text('Tap to see Hero animation'),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HeroDetailPage(
                heroTag: heroTag,
                color: color,
                title: title,
                icon: icon,
                isCircle: isCircle,
              ),
            ),
          );
        },
      ),
    );
  }
}

class HeroDetailPage extends StatelessWidget {
  final String heroTag;
  final Color color;
  final String title;
  final IconData icon;
  final bool isCircle;

  const HeroDetailPage({
    super.key,
    required this.heroTag,
    required this.color,
    required this.title,
    required this.icon,
    this.isCircle = false,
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
            Hero(
              tag: heroTag,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: color,
                  shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
                  borderRadius: isCircle ? null : BorderRadius.circular(20),
                ),
                child: Icon(icon, color: Colors.white, size: 100),
              ),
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
                'Đây là Hero animation! Widget được chia sẻ giữa 2 màn hình sẽ có transition mượt mà khi navigate.',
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
