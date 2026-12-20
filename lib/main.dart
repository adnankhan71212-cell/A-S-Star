
import 'package:flutter/material.dart';

void main() => runApp(const ASStarApp());

const purple = Color(0xFF8B5CF6);
const gold = Color(0xFFFFD166);
const bg = Color(0xFF0B0912);

class ASStarApp extends StatelessWidget {
  const ASStarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'A.S Star',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final password = TextEditingController();
  bool create = false;

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  Widget field(TextEditingController controller, String hint, IconData icon,
      {bool secret = false}) {
    return TextField(
      controller: controller,
      obscureText: secret,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: purple),
        hintText: hint,
        filled: true,
        fillColor: Colors.white.withOpacity(.05),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(26),
            child: Column(
              children: [
                const Icon(Icons.star_rounded, size: 85, color: gold),
                const SizedBox(height: 12),
                const Text(
                  'A.S STAR',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 3,
                    color: gold,
                  ),
                ),
                const Text(
                  'SHARE • CONNECT • SHINE',
                  style: TextStyle(color: Colors.white60),
                ),
                const SizedBox(height: 35),
                Text(
                  create ? 'Create your account' : 'Welcome back',
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 25),
                field(email, 'Email address', Icons.mail_outline),
                const SizedBox(height: 13),
                field(password, 'Password', Icons.lock_outline,
                    secret: true),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: purple,
                    ),
                    onPressed: () {
                      if (email.text.trim().isEmpty ||
                          password.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Enter email and password'),
                          ),
                        );
                        return;
                      }

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const MainShell(),
                        ),
                      );
                    },
                    child: Text(create ? 'CREATE ACCOUNT' : 'LOG IN'),
                  ),
                ),
                const SizedBox(height: 15),
                OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Google login is not connected yet.'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.g_mobiledata),
                  label: const Text('Continue with Google'),
                ),
                TextButton(
                  onPressed: () => setState(() => create = !create),
                  child: Text(
                    create
                        ? 'Already have an account? Log in'
                        : 'New to A.S Star? Create account',
                    style: const TextStyle(color: gold),
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  'Prototype preview • Online sign-in is not connected',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white38, fontSize: 11),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  final pages = const [
    FeedPage(),
    ReelsPage(),
    MessagesPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF15111F),
        selectedIndex: index,
        onDestinationSelected: (v) => setState(() => index = v),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.play_circle_outline),
            label: 'Reels',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            label: 'Chat',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('A.S Star ⭐'),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const NotificationsPage(),
              ),
            ),
            icon: const Icon(Icons.notifications_none),
          ),
          IconButton(
            onPressed: () => showDialog(
              context: context,
              builder: (_) => const UploadDialog(),
            ),
            icon: const Icon(Icons.add_box_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Stories',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 90,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                Story(name: 'Your story'),
                Story(name: 'Aisha'),
                Story(name: 'Rahul'),
                Story(name: 'Maya'),
                Story(name: 'Zoya'),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const PostCard(
            name: 'A.S Star Community',
            caption: 'Welcome to A.S Star! Share your moments and shine together.',
          ),
          const PostCard(
            name: 'Maya',
            caption: 'A little sunshine makes every day brighter ☀️',
          ),
        ],
      ),
    );
  }
}

class Story extends StatelessWidget {
  final String name;

  const Story({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 14),
      child: Column(
        children: [
          Container(
            width: 62,
            height: 62,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: purple, width: 2),
            ),
            child: const CircleAvatar(
              backgroundColor: Color(0xFF302344),
              child: Icon(Icons.person, color: gold),
            ),
          ),
          const SizedBox(height: 5),
          Text(name, style: const TextStyle(fontSize: 11)),
        ],
      ),
    );
  }
}

class PostCard extends StatefulWidget {
  final String name;
  final String caption;

  const PostCard({
    super.key,
    required this.name,
    required this.caption,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool liked = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF171321),
      margin: const EdgeInsets.only(bottom: 18),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  backgroundColor: purple,
                  child: Icon(Icons.person, color: gold),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    widget.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              height: 190,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF38245D),
                    Color(0xFF171321),
                    Color(0xFF5B2E68),
                  ],
                ),
              ),
              child: const Center(
                child: Icon(Icons.auto_awesome, size: 58, color: gold),
              ),
            ),
            const SizedBox(height: 12),
            Text(widget.caption),
            Row(
              children: [
                IconButton(
                  onPressed: () => setState(() => liked = !liked),
                  icon: Icon(
                    liked ? Icons.favorite : Icons.favorite_border,
                    color: liked ? Colors.pink : Colors.white,
                  ),
                ),
                const Icon(Icons.mode_comment_outlined),
                const SizedBox(width: 14),
                const Icon(Icons.send_outlined),
                const Spacer(),
                const Icon(Icons.bookmark_border),
              ],
            ),
            Text(
              liked ? 'You and others like this' : 'Be the first to like',
              style: const TextStyle(color: Colors.white54, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class ReelsPage extends StatelessWidget {
  const ReelsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reels')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.video_library_outlined, size: 72, color: purple),
            const SizedBox(height: 16),
            const Text(
              'Your Reels space',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Short videos will appear here.'),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () => showDialog(
                context: context,
                builder: (_) => const UploadDialog(),
              ),
              icon: const Icon(Icons.add),
              label: const Text('Create a Reel'),
            ),
          ],
        ),
      ),
    );
  }
}

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Messages')),
      body: ListView(
        children: const [
          ListTile(
            leading: CircleAvatar(child: Text('A')),
            title: Text('A.S Star Team'),
            subtitle: Text('Welcome to your new community'),
          ),
          ListTile(
            leading: CircleAvatar(child: Text('M')),
            title: Text('Maya'),
            subtitle: Text('Say hello!'),
          ),
        ],
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 35),
            const CircleAvatar(
              radius: 48,
              backgroundColor: purple,
              child: Icon(Icons.person, size: 52, color: gold),
            ),
            const SizedBox(height: 14),
            const Text(
              'A.S Star User',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Add your bio here ✨',
              style: TextStyle(color: Colors.white60),
            ),
            const SizedBox(height: 22),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Stat(label: 'Posts', value: '0'),
                Stat(label: 'Followers', value: '0'),
                Stat(label: 'Following', value: '0'),
              ],
            ),
            const SizedBox(height: 24),
            OutlinedButton(
              onPressed: () {},
              child: const Text('Edit Profile'),
            ),
          ],
        ),
      ),
    );
  }
}

class Stat extends StatelessWidget {
  final String label;
  final String value;

  const Stat({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: gold,
          ),
        ),
        Text(label, style: const TextStyle(color: Colors.white60)),
      ],
    );
  }
}

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: const Center(child: Text('You’re all caught up! ✨')),
    );
  }
}

class UploadDialog extends StatelessWidget {
  const UploadDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF211A2E),
      title: const Text('Create a post'),
      content: const Text(
        'Photo and video upload will be enabled after connecting storage.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('OK'),
        ),
      ],
    );
  }
}
