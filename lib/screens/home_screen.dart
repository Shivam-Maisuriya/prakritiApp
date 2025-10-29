import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import 'quiz_screen.dart';
import 'tips_screen.dart';
import 'tracker_screen.dart';
import 'profile_screen.dart';
import 'knowledge_screen.dart';
import '../widgets/prakriti_card.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final user = appState.user;
    final prak = user?.prakriti ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('PrakrutiApp'),
        actions: [
          IconButton(
              onPressed: () => appState.setDarkMode(!appState.darkMode),
              icon: Icon(appState.darkMode ? Icons.light_mode : Icons.dark_mode)),
          IconButton(
              onPressed: () async {
                await appState.logout();
                Navigator.pushReplacementNamed(context, '/');
              },
              icon: const Icon(Icons.logout))
        ],
      ),
      body: ListView(padding: const EdgeInsets.all(12), children: [
        Text('Hello, ${user?.name ?? 'Guest'}', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            title: const Text('Find your Prakriti'),
            subtitle: const Text('Take the detailed quiz to discover your constitution'),
            trailing: ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => QuizScreen())), child: const Text('Start')),
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            title: const Text('Daily Tracker'),
            subtitle: const Text('Track water, exercise & sleep'),
            trailing: ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TrackerScreen())), child: const Text('Open')),
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            title: const Text('Ayurveda Knowledge'),
            subtitle: const Text('Learn about elements, doshas and prevention'),
            trailing: ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => KnowledgeScreen())), child: const Text('Read')),
          ),
        ),
        const SizedBox(height: 12),
        if (prak.isEmpty)
          const ListTile(title: Text('Your Prakriti: Unknown'), subtitle: Text('Take the quiz to get personalized tips'))
        else
          PrakritiCard(prakriti: prak, summary: prak.startsWith('Vata') ? 'Warm, grounding routine' : prak.startsWith('Pitta') ? 'Cooling & calming' : 'Light & active'),
        const SizedBox(height: 12),
        ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TipsScreen(prakriti: prak))), child: const Text('View Recommendations')),
        const SizedBox(height: 8),
        ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileScreen())), child: const Text('Profile')),
      ]),
    );
  }
}
