import 'package:flutter/material.dart';
import 'home_screen.dart';

class UserDetailsScreen extends StatefulWidget {
  const UserDetailsScreen({super.key});

  @override
  _UserDetailsScreenState createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();

  String bodyType = "Lean";
  String dietType = "Veg";

  InputDecoration inputStyle(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: Colors.grey),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.cyanAccent),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.purpleAccent),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("NutriSync Setup ⚡")),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            // 🔹 Weight
            TextField(
              controller: weightController,
              style: TextStyle(color: Colors.white),
              decoration: inputStyle("Weight (kg)"),
              keyboardType: TextInputType.number,
            ),

            SizedBox(height: 15),

            // 🔹 Height
            TextField(
              controller: heightController,
              style: TextStyle(color: Colors.white),
              decoration: inputStyle("Height (cm)"),
              keyboardType: TextInputType.number,
            ),

            SizedBox(height: 20),

            // 🔹 Body Type Dropdown
            DropdownButtonFormField<String>(
              initialValue: bodyType,
              dropdownColor: Color(0xFF1E293B),
              style: TextStyle(color: Colors.white),
              decoration: inputStyle("Body Type"),
              items: ["Lean", "Mid", "Fat"]
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e, style: TextStyle(color: Colors.white)),
                      ))
                  .toList(),
              onChanged: (val) => setState(() => bodyType = val!),
            ),

            SizedBox(height: 15),

            // 🔹 Diet Type Dropdown
            DropdownButtonFormField<String>(
              initialValue: dietType,
              dropdownColor: Color(0xFF1E293B),
              style: TextStyle(color: Colors.white),
              decoration: inputStyle("Diet Type"),
              items: ["Veg", "Non-Veg"]
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e, style: TextStyle(color: Colors.white)),
                      ))
                  .toList(),
              onChanged: (val) => setState(() => dietType = val!),
            ),

            SizedBox(height: 30),

            // 🔥 Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyanAccent,
                foregroundColor: Colors.black,
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HomeScreen(
                      weight: weightController.text,
                      height: heightController.text,
                      bodyType: bodyType,
                      dietType: dietType,
                    ),
                  ),
                );
              },
              child: Text("Continue"),
            )
          ],
        ),
      ),
    );
  }
}