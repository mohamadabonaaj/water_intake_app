import 'package:flutter/material.dart';



void main() {
  runApp(const WaterApp());
}

class WaterApp extends StatelessWidget {
  const WaterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: WaterCalculator(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class WaterCalculator extends StatefulWidget {
  const WaterCalculator({super.key});

  @override
  _WaterCalculatorState createState() => _WaterCalculatorState();
}

class _WaterCalculatorState extends State<WaterCalculator> {
  final TextEditingController weightController = TextEditingController();
  double? result;

  String activityLevel = "Low";
  final List<String> activityOptions = ["Low", "Medium", "High"];

  double calculateWaterIntake(double weight, String activity) {
    double base = weight * 0.033; // Liters per day

    if (activity == "Medium") base += 0.3;
    if (activity == "High") base += 0.6;

    return base;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Water Intake Calculator"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Enter your weight (kg)",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),

            // Weight input
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Weight in kg",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Select activity level",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),

            // Activity dropdown
            DropdownButtonFormField(
              initialValue: activityLevel,
              items: activityOptions.map((level) {
                return DropdownMenuItem(
                  value: level,
                  child: Text(level),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  activityLevel = value.toString();
                });
              },
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            // Calculate button
            Center(
              child: ElevatedButton(
                onPressed: () {
                  if (weightController.text.isNotEmpty) {
                    double weight = double.parse(weightController.text);
                    setState(() {
                      result = calculateWaterIntake(weight, activityLevel);
                    });
                  }
                },
                child: const Text("Calculate"),
              ),
            ),

            const SizedBox(height: 30),

            // Result
            if (result != null)
              Center(
                child: Card(
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text(
                      "Recommended Intake:\n${result!.toStringAsFixed(2)} liters/day",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
