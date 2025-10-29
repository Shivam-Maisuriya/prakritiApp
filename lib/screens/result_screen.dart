import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import 'tips_screen.dart';

class ResultScreen extends StatelessWidget {
  final Map<String, int>? scores;
  const ResultScreen({this.scores});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final user = appState.user;
    final v = scores?['v'] ?? user?.vataScore ?? 0;
    final p = scores?['p'] ?? user?.pittaScore ?? 0;
    final k = scores?['k'] ?? user?.kaphaScore ?? 0;

    Map<String, int> mapScores = {'Vata': v, 'Pitta': p, 'Kapha': k};
    final sorted = mapScores.keys.toList()..sort((a, b) => mapScores[b]!.compareTo(mapScores[a]!));
    String dominant;
    if (mapScores[sorted[0]] == mapScores[sorted[1]]) {
      dominant = '${sorted[0]}-${sorted[1]}';
    } else {
      dominant = sorted.first;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Your Prakriti')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Your dominant dosha:', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(dominant, style: Theme.of(context).textTheme.headlineLarge),
          const SizedBox(height: 12),
          Text('Scores — Vata: $v | Pitta: $p | Kapha: $k'),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TipsScreen(prakriti: dominant))), child: const Text('View Personalized Tips')),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: () {
            // retake quiz
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => Navigator.defaultRouteName.isEmpty ? Container() : Container()));
            // simpler: go to quiz screen
            Navigator.pushReplacementNamed(context, '/quiz');
          }, child: const Text('Retake Quiz')),
        ]),
      ),
    );
  }
}
