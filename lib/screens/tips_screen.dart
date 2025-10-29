import 'package:flutter/material.dart';
import '../providers/app_state.dart';
import 'package:provider/provider.dart';
import '../services/notification_service.dart';

final Map<String, Map<String, dynamic>> prakritiTips = {
  'Vata': {
    'summary': 'Warm, grounding foods; regular routine; oil massage',
    'diet': ['Warm soups', 'Cooked root vegetables', 'Ghee', 'Warm milk'],
    'avoid': ['Cold/raw foods', 'Excess travel', 'Caffeine'],
    'routine': ['Abhyanga (oil massage)', 'Regular sleep & meals', 'Gentle yoga']
  },
  'Pitta': {
    'summary': 'Cooling foods; calming practices; moderation',
    'diet': ['Cucumber', 'Melons', 'Coconut water', 'Bitter greens'],
    'avoid': ['Spicy/fried foods', 'Alcohol', 'Excess heat'],
    'routine': ['Cool showers', 'Mindful breathing breaks', 'Midday rest']
  },
  'Kapha': {
    'summary': 'Light, warming and stimulating; regular exercise',
    'diet': ['Light soups', 'Spices like ginger', 'Bitter vegetables', 'Less sweets'],
    'avoid': ['Heavy/oily foods', 'Excess sleep', 'Cold/damp foods'],
    'routine': ['Wake early', 'Vigorous exercise', 'Dry brushing']
  }
};

class TipsScreen extends StatelessWidget {
  final String prakriti;
  const TipsScreen({required this.prakriti});

  @override
  Widget build(BuildContext context) {
    final data = prakritiTips.containsKey(prakriti.split('-').first) ? prakritiTips[prakriti.split('-').first!] : {};
    final ns = NotificationService();
    return Scaffold(
      appBar: AppBar(title: Text('$prakriti Recommendations')),
      body: data!.isEmpty
          ? const Center(child: Text('Take quiz to get recommendations'))
          : Padding(
              padding: const EdgeInsets.all(12),
              child: ListView(
                children: [
                  Text(data['summary'] ?? '', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),
                  Text('Diet', style: Theme.of(context).textTheme.titleSmall),
                  ...List<Widget>.from((data['diet'] as List).map((d) => ListTile(title: Text(d)))),
                  const SizedBox(height: 8),
                  Text('Avoid', style: Theme.of(context).textTheme.titleSmall),
                  ...List<Widget>.from((data['avoid'] as List).map((d) => ListTile(title: Text(d)))),
                  const SizedBox(height: 8),
                  Text('Routine', style: Theme.of(context).textTheme.titleSmall),
                  ...List<Widget>.from((data['routine'] as List).map((d) => ListTile(title: Text(d)))),
                  const SizedBox(height: 14),
                  ElevatedButton(
                      onPressed: () async {
                        await ns.scheduleInMinutes('Prakruti Reminder', '5-min breathing / stretch', 1);
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Reminder scheduled in 1 minute')));
                      },
                      child: const Text('Schedule a 1-minute reminder')),
                ],
              ),
            ),
    );
  }
}
