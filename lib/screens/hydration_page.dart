import 'package:flutter/material.dart';
import '../widgets/result_card.dart';
import '../models/sport_model.dart';

class HydrationPage extends StatefulWidget {
  const HydrationPage({super.key});

  @override
  State<HydrationPage> createState() => _HydrationPageState();
}

class _HydrationPageState extends State<HydrationPage> {
  String? selectedSport;
  final durationController = TextEditingController();
  bool heavySweating = false;

  String resultText = "";
  IconData? resultIcon;

  final List<Sport> sports = [
    Sport("Running", Icons.directions_run, 0.1),
    Sport("Football", Icons.sports_soccer, 0.15),
    Sport("Gym", Icons.fitness_center, 0.05),
    Sport("Boxing", Icons.sports_mma, 0.2),
  ];

  void calculateHydration() {
    if (selectedSport == null || durationController.text.isEmpty) {
      setState(() {
        resultText = "Please fill all fields.";
        resultIcon = Icons.error;
      });
      return;
    }

    double duration = double.parse(durationController.text);
    Sport chosenSport = sports.firstWhere((s) => s.name == selectedSport);

    double waterLiters = (duration / 30) * 0.5;

    if (heavySweating) {
      waterLiters += 0.3;
    }

    waterLiters += chosenSport.extraWater;

    setState(() {
      resultText =
          "Recommended Water Intake: ${waterLiters.toStringAsFixed(1)} Liters\nSport: ${chosenSport.name}";
      resultIcon = chosenSport.icon;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hydration Calculator"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            DropdownButton<String>(
              hint: const Text("Select Sport"),
              value: selectedSport,
              isExpanded: true,
              items: sports.map((sport) {
                return DropdownMenuItem(
                  value: sport.name,
                  child: Row(
                    children: [
                      Icon(sport.icon),
                      const SizedBox(width: 8),
                      Text(sport.name),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedSport = value;
                });
              },
            ),

            const SizedBox(height: 15),

            TextField(
              controller: durationController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Training Duration (minutes)",
              ),
            ),

            CheckboxListTile(
              title: const Text("Heavy Sweating?"),
              value: heavySweating,
              onChanged: (value) {
                setState(() {
                  heavySweating = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calculateHydration,
              child: const Text("Calculate"),
            ),

            const SizedBox(height: 20),

            ResultCard(
              text: resultText,
              icon: resultIcon,
            ),
          ],
        ),
      ),
    );
  }
}
