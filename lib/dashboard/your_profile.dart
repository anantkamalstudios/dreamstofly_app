import 'package:flutter/material.dart';

class YourDetailsPage extends StatefulWidget {
  @override
  _YourDetailsPageState createState() => _YourDetailsPageState();
}

class _YourDetailsPageState extends State<YourDetailsPage> {
  String interestedIn = "India";
  String gender = "Male";
  String courseLevel = "Undergraduate";

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text("Your Details",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
        backgroundColor: Colors.purple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile icon
            CircleAvatar(
              radius: 40,
              backgroundImage: AssetImage('assets/profile.jpg'),
            ),
            const SizedBox(height: 20),

            // Interested In
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Interested In",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
            Row(
              children: [
                Radio<String>(
                  value: "India",
                  groupValue: interestedIn,
                  onChanged: (val) => setState(() => interestedIn = val!),
                ),
                const Text("India"),
                Radio<String>(
                  value: "Abroad",
                  groupValue: interestedIn,
                  onChanged: (val) => setState(() => interestedIn = val!),
                ),
                const Text("Abroad"),
                Radio<String>(
                  value: "Both",
                  groupValue: interestedIn,
                  onChanged: (val) => setState(() => interestedIn = val!),
                ),
                const Text("Both"),
              ],
            ),
            const SizedBox(height: 10),

            // Full Name
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Full Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            // Email
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            // Mobile Number with Country Code
            Row(
              children: [
                Container(
                  width: 80,
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: "+91",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: mobileController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: "Mobile Number",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Gender
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Gender",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
            Row(
              children: [
                Radio<String>(
                  value: "Male",
                  groupValue: gender,
                  onChanged: (val) => setState(() => gender = val!),
                ),
                const Text("Male"),
                Radio<String>(
                  value: "Female",
                  groupValue: gender,
                  onChanged: (val) => setState(() => gender = val!),
                ),
                const Text("Female"),
                Radio<String>(
                  value: "Other",
                  groupValue: gender,
                  onChanged: (val) => setState(() => gender = val!),
                ),
                const Text("Other"),
              ],
            ),
            const SizedBox(height: 10),

            // Course Level
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Course Level",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
            DropdownButtonFormField<String>(
              value: courseLevel,
              items: [
                "Undergraduate",
                "Postgraduate",
                "Diploma",
                "PhD"
              ]
                  .map((level) =>
                  DropdownMenuItem(value: level, child: Text(level)))
                  .toList(),
              onChanged: (val) => setState(() => courseLevel = val!),
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),
            const SizedBox(height: 20),

            // Save & Next Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: () {
                  // save and go to next page
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Details Saved. Going Next...")),
                  );
                },
                child: const Text("Save & Next",style: TextStyle(color:Colors.white),),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
