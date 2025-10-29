import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../models/user_model.dart';

class ProfileScreen extends StatefulWidget {
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _nameCtrl;
  bool _editing = false;

  @override
  void initState() {
    super.initState();
    final user = Provider.of<AppState>(context, listen: false).user;
    _nameCtrl = TextEditingController(text: user?.name ?? '');
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final user = appState.user;
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Email: ${user?.email ?? '-'}'),
          const SizedBox(height: 8),
          TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Name'), readOnly: !_editing),
          const SizedBox(height: 12),
          Row(children: [
            ElevatedButton(
                onPressed: () async {
                  if (_editing) {
                    // save
                    final u = UserModel(
                        name: _nameCtrl.text.trim(),
                        email: user?.email ?? '',
                        prakriti: user?.prakriti ?? '',
                        vataScore: user?.vataScore ?? 0,
                        pittaScore: user?.pittaScore ?? 0,
                        kaphaScore: user?.kaphaScore ?? 0);
                    await appState.setUser(u);
                  }
                  setState(() => _editing = !_editing);
                },
                child: Text(_editing ? 'Save' : 'Edit')),
            const SizedBox(width: 8),
            ElevatedButton(onPressed: () async { await appState.logout(); Navigator.pushReplacementNamed(context, '/'); }, child: const Text('Logout')),
          ]),
          const SizedBox(height: 12),
          Text('Prakriti: ${user?.prakriti ?? 'Unknown'}'),
          const SizedBox(height: 8),
          Text('Scores: Vata ${user?.vataScore ?? 0} | Pitta ${user?.pittaScore ?? 0} | Kapha ${user?.kaphaScore ?? 0}'),
        ]),
      ),
    );
  }
}
