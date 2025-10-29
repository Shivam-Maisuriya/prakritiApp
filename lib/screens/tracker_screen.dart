import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';

class TrackerScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Daily Tracker')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(children: [
          SwitchListTile(
            title: const Text('Drank water today'),
            value: appState.tracker['water'] ?? false,
            onChanged: (v) => appState.setTracker('water', v),
          ),
          SwitchListTile(
            title: const Text('Did exercise today'),
            value: appState.tracker['exercise'] ?? false,
            onChanged: (v) => appState.setTracker('exercise', v),
          ),
          SwitchListTile(
            title: const Text('Had restful sleep'),
            value: appState.tracker['sleep'] ?? false,
            onChanged: (v) => appState.setTracker('sleep', v),
          ),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Progress saved locally'))), child: const Text('Save')),
        ]),
      ),
    );
  }
}
