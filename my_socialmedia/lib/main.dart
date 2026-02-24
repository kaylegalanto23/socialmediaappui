import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() => runApp(const BlynkApp());

class BlynkApp extends StatelessWidget {
  const BlynkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFE1F5FE), // Frost Light Blue
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFE1F5FE),
          foregroundColor: Color(0xFF1A237E),
          elevation: 0,
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A237E),
          primary: const Color(0xFF1A237E),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const ChatHubScreen(),
    const Center(child: Text("Post Highlight")),
    const Center(child: Text("Leaderboards")),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.1), blurRadius: 10)],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFFF0F9FF),
          selectedItemColor: const Color(0xFF1A237E),
          unselectedItemColor: Colors.blueGrey.shade300,
          elevation: 0,
          showSelectedLabels: false,
          items: const [
            BottomNavigationBarItem(icon: Icon(FontAwesomeIcons.houseUser), label: ""),
            BottomNavigationBarItem(icon: Icon(FontAwesomeIcons.circleNodes), label: ""),
            BottomNavigationBarItem(icon: Icon(FontAwesomeIcons.circlePlus, size: 28), label: ""),
            BottomNavigationBarItem(icon: Icon(FontAwesomeIcons.award), label: ""),
            BottomNavigationBarItem(icon: Icon(FontAwesomeIcons.solidCircleUser), label: ""),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// HOME SCREEN (Feed)
// ─────────────────────────────────────────────
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _activeFilter = "All";

  final List<Map<String, dynamic>> _games = [
    {"name": "All", "icon": FontAwesomeIcons.borderAll, "color": const Color(0xFF546E7A)},
    {"name": "Valorant", "icon": FontAwesomeIcons.crosshairs, "color": const Color(0xFFFF4655)},
    {"name": "Roblox", "icon": FontAwesomeIcons.cube, "color": const Color(0xFF283593)},
    {"name": "Minecraft", "icon": FontAwesomeIcons.cubes, "color": const Color(0xFF2E7D32)},
    {"name": "Crossfire", "icon": FontAwesomeIcons.fire, "color": const Color(0xFFD84315)},
    {"name": "LoL", "icon": FontAwesomeIcons.shieldHalved, "color": const Color(0xFF1565C0)},
  ];

  final List<Map<String, String>> _allPosts = [
    {"user": "Namjosh08", "game": "Valorant", "content": "Clean Ace on Haven! Immortal lobbies are crazy today. 🎯", "likes": "1.2k", "comments": "42", "image": "https://external-preview.redd.it/jett-ace-just-wanted-to-share-v-v0-CPG7EqHotHMsvwkdjvJsETU7u6qcj5xZFEJ7n7DaIwU.png?format=pjpg&auto=webp&s=1f43ed8ffc6b345bd1d3d5129575f9097bcd1d42"},
    {"user": "BasketBallPerson", "game": "Roblox", "content": "Is there any advice you can give me for a good design for my garden?'! 🌸", "likes": "2.5k", "comments": "140", "image": "https://staticg.sportskeeda.com/editor/2025/05/a2831-17483385073082-1920.jpg?w=640"},
    {"user": "itsnott_kai", "game": "Valorant", "content": "Just reached Immortal Who wants to duo? 🔫", "likes": "5.4k", "comments": "310", "image": "https://i.ytimg.com/vi/DsFgR5E2aZs/maxresdefault.jpg"},
    {"user": "Steve_Builds", "game": "Minecraft", "content": "The deep dark city is terrifying but the loot is worth it. 🏰", "likes": "950", "comments": "128", "image": "https://staticg.sportskeeda.com/editor/2023/06/e23d5-16870741437314-1920.jpg"},
    {"user": "Jandel", "game": "Roblox", "content": "Huge corn harvest in Garden Horizon 🌽💰 My crops just ripened (2.2x) and the farm is booming! Best farming sim ever!", "likes": "1.8k", "comments": "56", "image": "https://i.ytimg.com/vi/UgUSi4M33oQ/maxresdefault.jpg"},
    {"user": "itsnott_kai", "game": "LoL", "content": "Diamond promos were a success! Mid gap was real. 🏆", "likes": "1.5k", "comments": "89", "image": "https://images.ctfassets.net/dfz9q4gdpbey/5xRnh2dnILpb1yUSddUCws/330c21c90386a27349d4f5374d0776f3/diamond4.png"},
    {"user": "Je3ppoyyy", "game": "Crossfire", "content": "Ghost mode clutch. They didn't even see me. 👻", "likes": "3.2k", "comments": "150", "image": "https://i.ytimg.com/vi/x5VBJKFsi0Y/maxresdefault.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> displayedPosts = _activeFilter == "All"
        ? _allPosts
        : _allPosts.where((p) => p['game'] == _activeFilter).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("BLYNK", style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2)),
        actions: [IconButton(icon: const Icon(FontAwesomeIcons.paperPlane, size: 20), onPressed: () {})],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: _games.length,
              itemBuilder: (context, i) => _filterIcon(_games[i]),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: displayedPosts.length,
              itemBuilder: (context, i) => _PostCard(post: displayedPosts[i]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterIcon(Map<String, dynamic> game) {
    bool isActive = _activeFilter == game['name'];
    return GestureDetector(
      onTap: () => setState(() => _activeFilter = game['name']!),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isActive ? game['color'] : const Color(0xFFF0F9FF),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(color: isActive ? game['color'].withOpacity(0.3) : Colors.blue.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 4))
                ],
              ),
              child: Icon(game['icon'], size: 20, color: isActive ? Colors.white : Colors.blueGrey),
            ),
            const SizedBox(height: 5),
            Text(game['name'], style: TextStyle(fontSize: 10, color: const Color(0xFF1A237E), fontWeight: isActive ? FontWeight.bold : FontWeight.normal)),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// CHAT HUB SCREEN
// ─────────────────────────────────────────────
class ChatHubScreen extends StatefulWidget {
  const ChatHubScreen({super.key});

  @override
  State<ChatHubScreen> createState() => _ChatHubScreenState();
}

class _ChatHubScreenState extends State<ChatHubScreen> {
  String _selectedChannel = "All";

  final List<Map<String, dynamic>> _channels = [
    {"name": "All", "icon": FontAwesomeIcons.globe, "color": const Color(0xFF546E7A)},
    {"name": "Valorant", "icon": FontAwesomeIcons.crosshairs, "color": const Color(0xFFFF4655)},
    {"name": "Roblox", "icon": FontAwesomeIcons.cube, "color": const Color(0xFF1A237E)},
    {"name": "Minecraft", "icon": FontAwesomeIcons.cubes, "color": const Color(0xFF2E7D32)},
    {"name": "Crossfire", "icon": FontAwesomeIcons.fire, "color": const Color(0xFFD84315)},
    {"name": "LoL", "icon": FontAwesomeIcons.shieldHalved, "color": const Color(0xFF1565C0)},
  ];

  final List<Map<String, dynamic>> _messages = [
    {"user": "Admin", "msg": "Welcome Kayle Galanto to the BLYNK Hub!", "channel": "All", "time": "9:00 AM", "hasImg": false},
    {"user": "Sova_Scout", "msg": "Check out this crazy shock dart lineup!", "channel": "Valorant", "time": "10:22 AM", "hasImg": true, "imgUrl": "https://images.unsplash.com/photo-1542751110-97427bbecf20?q=80&w=200"},
    {"user": "Kayle_Galanto", "msg": "Valorant ranked is intense tonight. Immortal rank is no joke.", "channel": "Valorant", "time": "10:30 AM", "hasImg": false},
    {"user": "Jett_Master", "msg": "Kayle, your Jett entry on Bind was insane!", "channel": "Valorant", "time": "10:31 AM", "hasImg": false},
    {"user": "GardenPro", "msg": "Finally finished my garden redesign in Grow a Garden.", "channel": "Roblox", "time": "10:35 AM", "hasImg": true, "imgUrl": "https://images.unsplash.com/photo-1558905734-b832c3a5ae73?q=80&w=200"},
    {"user": "Kayle_Galanto", "msg": "Trading legend seeds in Garden Horizon. DM me!", "channel": "Roblox", "time": "10:45 AM", "hasImg": false},
    {"user": "Steve88", "msg": "Found a double spawner at Y-54!", "channel": "Minecraft", "time": "11:15 AM", "hasImg": false},
    {"user": "MineKayle", "msg": "On my way to help mine those diamonds!", "channel": "Minecraft", "time": "11:20 AM", "hasImg": false},
    {"user": "YasuoMain", "msg": "Promoted to Diamond! LoL grind pays off.", "channel": "LoL", "time": "12:00 PM", "hasImg": false},
    {"user": "Kayle_Galanto", "msg": "Anyone down for a Crossfire ghost mode match?", "channel": "Crossfire", "time": "12:15 PM", "hasImg": false},
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredMessages = _selectedChannel == "All"
        ? _messages
        : _messages.where((m) => m['channel'] == _selectedChannel).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Gamer Hub", style: TextStyle(fontWeight: FontWeight.bold))),
      body: Row(
        children: [
          Container(
            width: 75,
            decoration: const BoxDecoration(color: Color(0xFFF0F9FF), border: Border(right: BorderSide(color: Color(0xFFB2EBF2)))),
            child: ListView.builder(
              itemCount: _channels.length,
              itemBuilder: (context, i) => _sidebarItem(_channels[i]),
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Text("# $_selectedChannel-channel", style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1A237E))),
                ),
                const Divider(height: 1, color: Color(0xFFB2EBF2)),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(10),
                    itemCount: filteredMessages.length,
                    itemBuilder: (context, i) => _buildChatBubble(filteredMessages[i]),
                  ),
                ),
                _chatBar(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatBubble(Map<String, dynamic> message) {
    bool isMe = message['user'] == "Kayle_Galanto";
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
            children: [
              Text(message['user']!, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: isMe ? Colors.indigo : const Color(0xFF1A237E))),
              const SizedBox(width: 8),
              Text(message['time']!, style: const TextStyle(fontSize: 10, color: Colors.blueGrey)),
            ],
          ),
          Container(
            margin: const EdgeInsets.only(top: 4),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: isMe ? const Color(0xFFE8EAF6) : const Color(0xFFF0F9FF),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFB2EBF2))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(message['msg']!, style: const TextStyle(fontSize: 14, color: Color(0xFF37474F))),
                if (message['hasImg']) ...[
                  const SizedBox(height: 10),
                  ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(message['imgUrl']!, height: 120, width: double.infinity, fit: BoxFit.cover)),
                ]
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sidebarItem(Map<String, dynamic> channel) {
    bool isSelected = _selectedChannel == channel['name'];
    return GestureDetector(
      onTap: () => setState(() => _selectedChannel = channel['name']),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: isSelected ? channel['color'] : Colors.transparent, borderRadius: BorderRadius.circular(15)),
        child: Icon(channel['icon'], size: 18, color: isSelected ? Colors.white : Colors.blueGrey),
      ),
    );
  }

  Widget _chatBar() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Message #$_selectedChannel",
          filled: true,
          fillColor: const Color(0xFFF0F9FF),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: const BorderSide(color: Color(0xFFB2EBF2))),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: const BorderSide(color: Color(0xFFB2EBF2))),
          prefixIcon: const Icon(Icons.add_circle_outline, color: Colors.blueGrey),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PROFILE SCREEN (Kayle Galanto)
// ─────────────────────────────────────────────
// Replace the ProfileScreen class in your main.dart with this updated version:

// ─────────────────────────────────────────────
// PROFILE SCREEN (Kayle Galanto)
// ─────────────────────────────────────────────
// ─────────────────────────────────────────────
// PROFILE SCREEN (Kayle Galanto)
// ─────────────────────────────────────────────
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> myGamePosts = [
      {
        "game": "Valorant",
        "desc": "Clutching Immortal lobbies. 🎯",
        "img": "https://files.bo3.gg/uploads/image/34087/image/webp-23c8715c77e4d3aab224a333df882306.webp"
      },
      {
        "game": "Roblox",
        "desc": "Garden Horizon! 🌸",
        "img": "https://static0.gamerantimages.com/wordpress/wp-content/uploads/2026/02/garden-horizons-codes-3.jpg?q=49&fit=crop&w=825&dpr=2"
      },
      {
        "game": "Minecraft",
        "desc": "Deep cave mining trip. 💎",
        "img": "https://i.ytimg.com/vi/FerHuzsr-L0/maxresdefault.jpg"
      },
      {
        "game": "LoL",
        "desc": "Diamond promo was easy. 🏆",
        "img": "https://www.jaxon.gg/wp-content/uploads/2024/12/Viewing-League-of-Legends-match-history-768x432.jpg.webp"
      },
      {
        "game": "Crossfire",
        "desc": "Easy win. 🏆",
        "img": "https://i.ytimg.com/vi/YxySwgc9dHI/maxresdefault.jpg"
      },

    ];

    return Scaffold(
      appBar: AppBar(title: const Text("My Profile")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const CircleAvatar(
              radius: 60,
              backgroundColor: Color(0xFF1A237E),
              child: Icon(FontAwesomeIcons.solidUser, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 15),
            const Text(
              "Kayle Galanto",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1A237E)),
            ),
            const Text("itsnott_kai", style: TextStyle(color: Colors.blueGrey)),
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                ":P",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
            ),
            const Divider(),
            _buildStatSection(),
            const Divider(),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Favorite Games & Rank", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
            _buildGameItem("Valorant", "Immortal", FontAwesomeIcons.crosshairs, Colors.redAccent),
            _buildGameItem("Roblox", "User: Tapq12", FontAwesomeIcons.cube, Colors.indigo),
            _buildGameItem("Minecraft", "Miner", FontAwesomeIcons.cubes, Colors.green),
            _buildGameItem("League of Legends", "Diamond 1", FontAwesomeIcons.shieldHalved, Colors.blue),
            _buildGameItem("Crossfire", "Veteran", FontAwesomeIcons.fire, Colors.orange),

            const Divider(),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("My Game Captures", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 15),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1,
              ),
              itemCount: myGamePosts.length,
              itemBuilder: (context, i) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(myGamePosts[i]['img']!, fit: BoxFit.cover),
                      Container(color: Colors.black26),
                      Positioned(
                        bottom: 8,
                        left: 8,
                        child: Text(
                          myGamePosts[i]['game']!,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildStatSection() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _ProfileStat(label: "Posts", value: "542"),
          _ProfileStat(label: "Followers", value: "12.5k"),
          _ProfileStat(label: "Following", value: "342"),
        ],
      ),
    );
  }

  Widget _buildGameItem(String title, String rank, IconData icon, Color color) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(rank),
      trailing: const Icon(Icons.arrow_forward_ios, size: 14),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String label, value;
  const _ProfileStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1A237E))),
        Text(label, style: const TextStyle(color: Colors.blueGrey, fontSize: 12)),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// COMPONENTS
// ─────────────────────────────────────────────
class _PostCard extends StatelessWidget {
  final Map<String, String> post;
  const _PostCard({required this.post});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F9FF),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(backgroundColor: Color(0xFFB2EBF2), radius: 15, child: Icon(Icons.person, size: 15, color: Color(0xFF1A237E))),
              const SizedBox(width: 10),
              Text(post['user']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1A237E))),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: const Color(0xFF1A237E).withOpacity(0.05), borderRadius: BorderRadius.circular(10)),
                child: Text(post['game']!, style: const TextStyle(color: Color(0xFF1A237E), fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(post['content']!, style: const TextStyle(color: Color(0xFF37474F), fontSize: 14)),
          const SizedBox(height: 15),
          Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  post['image']!,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 200,
                    color: Colors.blueGrey.shade100,
                    child: const Icon(Icons.videogame_asset, color: Colors.white, size: 40),
                  ),
                ),
              ),
              const Icon(Icons.play_circle_outline, color: Colors.white, size: 50),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              const Icon(FontAwesomeIcons.solidHeart, color: Colors.pink, size: 16),
              const SizedBox(width: 6),
              Text(post['likes']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              const SizedBox(width: 20),
              const Icon(FontAwesomeIcons.comment, color: Colors.blueGrey, size: 16),
              const SizedBox(width: 6),
              Text(post['comments']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
            ],
          ),
        ],
      ),
    );
  }
}