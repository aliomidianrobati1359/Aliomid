

import 'package:flutter/material.dart';

void main() {
  runApp(const FootballEmpireApp());
}

class FootballEmpireApp extends StatelessWidget {
  const FootballEmpireApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Football Empire Club',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF172B55),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF10182B),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<String> titles = [
    'امپراتوری فوتبال',
    'لیگ‌های فوتبال',
    'بازیکنان',
    'باشگاه من',
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(titles[selectedIndex]),
          backgroundColor: const Color(0xFF172B55),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_outlined),
            ),
          ],
        ),
        body: selectedIndex == 0
    ? dashboard()
    : selectedIndex == 2
        ? playersPage()
        : sectionPage(titles[selectedIndex]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedIndex,
          backgroundColor: const Color(0xFF172B55),
          indicatorColor: const Color(0xFF704080),
          onDestinationSelected: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home),
              label: 'خانه',
            ),
            NavigationDestination(
              icon: Icon(Icons.emoji_events),
              label: 'لیگ‌ها',
            ),
            NavigationDestination(
              icon: Icon(Icons.people),
              label: 'بازیکنان',
            ),
            NavigationDestination(
              icon: Icon(Icons.shield),
              label: 'باشگاه من',
            ),
          ],
        ),
      ),
    );
  }

  Widget dashboard() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFF203E78),
                Color(0xFF522C60),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.sports_soccer, size: 48),
              SizedBox(height: 15),
              Text(
                'به امپراتوری فوتبال خوش آمدید!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text('اینجا دنیای مدیریت و رقابت فوتبال است.'),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const Text(
          'امکانات بازی',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        feature(Icons.emoji_events, 'لیگ‌های فوتبال', 'در رقابت‌ها شرکت کن'),
        feature(Icons.public, 'لیگ قهرمانان', 'برای قهرمانی بجنگ'),
        feature(Icons.groups, 'لیگ خصوصی', 'با دوستانت رقابت کن'),
        feature(Icons.person, 'بازیکنان', 'تیم رؤیایی خودت را بساز'),
        feature(Icons.account_balance_wallet, 'اقتصاد مجازی', 'مدیریت مالی باشگاه'),
        feature(Icons.shield, 'مدیریت باشگاه', 'امپراتوری خودت را بساز'),
      ],
    );
  }

  Widget feature(IconData icon, String title, String subtitle) {
    return Card(
      color: const Color(0xFF202B43),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFFB18AC7), size: 32),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_back_ios_new, size: 16),
      ),
    );
  }

  Widget sectionPage(String title) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.sports_soccer,
            size: 75,
            color: Color(0xFFB18AC7),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text('این بخش در مراحل بعدی تکمیل می‌شود.'),
        ],
      ),
    );
  }
}
Widget playersPage() {
  final players = [
    {
      'name': 'علی رضایی',
      'position': 'دروازه‌بان',
      'number': '1',
    },
    {
      'name': 'محمد احمدی',
      'position': 'مدافع',
      'number': '4',
    },
    {
      'name': 'رضا کریمی',
      'position': 'هافبک',
      'number': '8',
    },
    {
      'name': 'امیر حسینی',
      'position': 'مهاجم',
      'number': '10',
    },
  ];

  return Scaffold(
    appBar: AppBar(
      title: const Text('بازیکنان تیم'),
      backgroundColor: Colors.blue[900],
    ),
    body: ListView.builder(
      itemCount: players.length,
      itemBuilder: (context, index) {
        final player = players[index];

        return Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: CircleAvatar(
              child: Text(player['number']!),
            ),
            title: Text(player['name']!),
            subtitle: Text(player['position']!),
            trailing: const Icon(Icons.sports_soccer),
          ),
        );
      },
    ),
  );
}
