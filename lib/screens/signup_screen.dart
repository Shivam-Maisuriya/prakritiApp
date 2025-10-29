import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../utils/validators.dart';
import '../models/user_model.dart';
import '../providers/app_state.dart';
import 'quiz_screen.dart';

class SignupScreen extends StatefulWidget {
  final String? prefillEmail;
  const SignupScreen({this.prefillEmail});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _form = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final AuthService _auth = AuthService();
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    if (widget.prefillEmail != null) _emailCtrl.text = widget.prefillEmail!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create account')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _form,
          child: Column(children: [
            TextFormField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Name'), validator: (v) => validateNotEmpty(v, 'Name')),
            const SizedBox(height: 12),
            TextFormField(controller: _emailCtrl, decoration: const InputDecoration(labelText: 'Email'), validator: validateEmail),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _loading ? null : () async {
                if (!_form.currentState!.validate()) return;
                setState(() => _loading = true);
                await _auth.signup(_nameCtrl.text.trim(), _emailCtrl.text.trim());
                final user = UserModel(name: _nameCtrl.text.trim(), email: _emailCtrl.text.trim());
                await Provider.of<AppState>(context, listen: false).setUser(user);
                setState(() => _loading = false);
                // go to quiz right after signup
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => QuizScreen()));
              },
              child: _loading ? const CircularProgressIndicator() : const Text('Create account & Take Quiz'),
            )
          ]),
        ),
      ),
    );
  }
}
