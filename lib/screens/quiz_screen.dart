import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/constants.dart';
import '../widgets/quiz_card.dart';
import '../providers/app_state.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final Map<int, String> answers = {};
  bool _submitting = false;

  void _onAnswer(int idx, String val) {
    setState(() {
      answers[idx] = val;
    });
  }

  void _submit() {
    // validation: all questions answered
    if (answers.length < prakritiQuestions.length) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please answer all questions')));
      return;
    }
    setState(() => _submitting = true);

    int v = 0, p = 0, k = 0;
    for (final a in answers.values) {
      if (a == 'Vata') v++;
      if (a == 'Pitta') p++;
      if (a == 'Kapha') k++;
    }

    // save to provider
    Provider.of<AppState>(context, listen: false).updateScores(v, p, k);

    final res = {
      'v': v,
      'p': p,
      'k': k,
    };

    setState(() => _submitting = false);
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ResultScreen(scores: res)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prakriti Quiz')),
      body: ListView.builder(
        itemCount: prakritiQuestions.length + 1,
        itemBuilder: (context, index) {
          if (index < prakritiQuestions.length) {
            final q = prakritiQuestions[index];
            return QuizCard(
                question: q['question'] as String,
                options: Map<String, String>.from(q['options']),
                groupValue: answers[index],
                onChanged: (v) => _onAnswer(index, v));
          } else {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              child: ElevatedButton(
                onPressed: _submitting ? null : _submit,
                child: _submitting ? const CircularProgressIndicator() : const Text('Submit Quiz'),
              ),
            );
          }
        },
      ),
    );
  }
}
