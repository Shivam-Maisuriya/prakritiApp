import 'package:flutter/material.dart';

class KnowledgeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ayurveda Knowledge')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView(children: [
          Text('What is Ayurveda?', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          const Text('Ayurveda is an ancient Indian system of medicine that focuses on maintaining health through the balance of mind, body and spirit.'),
          const SizedBox(height: 12),
          const Text('Five elements: Ether (Space), Air, Fire, Water, Earth'),
          const SizedBox(height: 8),
          const Text('Tridosha: Vata (Air+Ether), Pitta (Fire+Water), Kapha (Earth+Water)'),
          const SizedBox(height: 8),
          const Text('Prakriti: your constitution determined by combination of doshas'),
          const SizedBox(height: 8),
          const Text('Disease process stages: accumulation, aggravation, overflow, relocation, manifestation, diversification'),
          const SizedBox(height: 12),
          const Text('Prevention: balanced diet, lifestyle, detox when needed, personalized care'),
        ]),
      ),
    );
  }
}
