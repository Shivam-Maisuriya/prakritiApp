import 'package:flutter/material.dart';

class PrakritiCard extends StatelessWidget {
  final String prakriti;
  final String summary;

  const PrakritiCard({required this.prakriti, required this.summary, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(prakriti, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(summary),
        ]),
      ),
    );
  }
}
