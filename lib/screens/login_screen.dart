import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../utils/validators.dart';
import '../providers/app_state.dart';
import 'signup_screen.dart';
import 'quiz_screen.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final AuthService _auth = AuthService();

  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login / Signup')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _form,
          child: Column(children: [
            TextFormField(controller: _emailCtrl, decoration: const InputDecoration(labelText: 'Email'), validator: validateEmail),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loading ? null : () async {
                if (!_form.currentState!.validate()) return;
                setState(() => _loading = true);
                final u = await _auth.login(_emailCtrl.text.trim());
                setState(() => _loading = false);
                if (u != null) {
                  // set into provider
                  Provider.of<AppState>(context, listen: false).setUser(u);
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen()));
                } else {
                  // go to signup flow (simple)
                  final should = await showDialog<bool>(context: context, builder: (c) {
                    return AlertDialog(
                      title: const Text('No account found'),
                      content: const Text('Would you like to create a new account with this email?'),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('No')),
                        ElevatedButton(onPressed: () => Navigator.pop(c, true), child: const Text('Yes')),
                      ],
                    );
                  });
                  if (should == true) {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => SignupScreen(prefillEmail: _emailCtrl.text.trim())));
                  }
                }
              },
              child: _loading ? const CircularProgressIndicator() : const Text('Continue'),
            )
          ]),
        ),
      ),
    );
  }
}
