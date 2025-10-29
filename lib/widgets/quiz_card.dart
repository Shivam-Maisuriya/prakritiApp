import 'package:flutter/material.dart';

class QuizCard extends StatelessWidget {
  final String question;
  final Map<String, String> options;
  final String? groupValue;
  final ValueChanged<String> onChanged;

  const QuizCard({
    required this.question,
    required this.options,
    required this.groupValue,
    required this.onChanged,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(question, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          ...options.entries.map((e) {
            return RadioListTile<String>(
              title: Text(e.value),
              value: e.key,
              groupValue: groupValue,
              onChanged: (v) => onChanged(v!),
            );
          })
        ]),
      ),
    );
  }
}
