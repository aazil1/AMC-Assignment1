import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AMC Flutter App - Sagon',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

// MAIN HOME PAGE
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      key: scaffoldKey,
      drawer: const AppDrawer(),
      body: SafeArea(
        child: Stack(
          children: [
            // Menu icon
            Positioned(
              top: 16,
              left: 16,
              child: MenuButton(
                onTap: () => scaffoldKey.currentState?.openDrawer(),
              ),
            ),

            // Profile icon
            Positioned(
              top: 16,
              right: 16,
              child: ProfileButton(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ProfileScreen(),
                  ),
                ),
              ),
            ),

            // Chat icon
            Positioned(
              right: 20,
              bottom: 20,
              child: ChatButton(
                onTap: () => showDialog<void>(
                  context: context,
                  builder: (_) => const Dialog(
                    insetPadding: EdgeInsets.all(24),
                    child: SizedBox(
                      width: 420,
                      height: 560,
                      child: ChatScreen(),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// MENU BUTTON
class MenuButton extends StatelessWidget {
  const MenuButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.menu),
      iconSize: 30,
      tooltip: 'Open menu',
      onPressed: onTap,
    );
  }
}

// PROFILE BUTTON
class ProfileButton extends StatelessWidget {
  const ProfileButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const CircleAvatar(
        radius: 20,
        backgroundColor: Color(0xFFE8E8E8),
        child: Icon(Icons.person, color: Colors.black87),
      ),
      tooltip: 'Open profile',
      onPressed: onTap,
    );
  }
}

// CHAT BUTTON
class ChatButton extends StatelessWidget {
  const ChatButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFE8E8E8),
      shape: const CircleBorder(),
      child: IconButton(
        icon: const Icon(Icons.chat_bubble_outline),
        iconSize: 28,
        tooltip: 'Open chat',
        onPressed: onTap,
      ),
    );
  }
}

// DRAWER MENU
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Menu',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ProfileScreen(),
                  ),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

// PROFILE SCREEN
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: const SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 42,
                backgroundColor: Color(0xFFE8E8E8),
                child: Icon(Icons.person, size: 48, color: Colors.black87),
              ),

              SizedBox(height: 16),

              Text(
                'Profile',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 8),

              Text('User', style: TextStyle(fontSize: 18)),

              SizedBox(height: 32),

              ProfileDetail(label: 'Name', value: 'Sagon'),

              SizedBox(height: 12),

              ProfileDetail(label: 'Email', value: 'Sagon918@gmail.com'),
            ],
          ),
        ),
      ),
    );
  }
}

// PROFILE DETAILS
class ProfileDetail extends StatelessWidget {
  const ProfileDetail({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),

          const SizedBox(height: 4),

          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}

// CHAT SCREEN
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();

  final List<MessageBubble> _messages = [
    const MessageBubble(text: 'Hi! How can I help you?', isFromUser: false),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // SEND MESSAGE
  void _sendMessage() {
    final message = _controller.text.trim();

    if (message.isEmpty) {
      return;
    }

    setState(() {
      _messages.add(MessageBubble(text: message, isFromUser: true));

      if (message.toLowerCase() == 'hi') {
        _messages.add(
          const MessageBubble(
            text: 'Hello! What can I do for you?',
            isFromUser: false,
          ),
        );
      } else {
        _messages.add(
          const MessageBubble(text: 'Hi lang po pwede.', isFromUser: false),
        );
      }
    });

    _controller.clear();
  }

  // CHAT INTERFACE
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 8, 12),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Chat',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: 'Close chat',
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(children: _messages),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    textInputAction: TextInputAction.send,
                    decoration: const InputDecoration(
                      hintText: 'Type a message',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send),
                  tooltip: 'Send',
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// CHAT MESSAGE BUBBLE
class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.text,
    required this.isFromUser,
  });

  final String text;
  final bool isFromUser;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isFromUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 280),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isFromUser ? Colors.black87 : const Color(0xFFE8E8E8),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          text,
          style: TextStyle(color: isFromUser ? Colors.white : Colors.black87),
        ),
      ),
    );
  }
}
