import 'package:flutter/material.dart';

class ProfessionalExperiencePage extends StatefulWidget {
  const ProfessionalExperiencePage({Key? key}) : super(key: key);

  @override
  State<ProfessionalExperiencePage> createState() => _ProfessionalExperiencePageState();
}

class _ProfessionalExperiencePageState extends State<ProfessionalExperiencePage> {
  List<Map<String, TextEditingController>> experienceList = [
    {
      "organization": TextEditingController(),
      "position": TextEditingController(),
      "from": TextEditingController(),
      "to": TextEditingController(),
    }
  ];

  void _addExperienceField() {
    setState(() {
      experienceList.add({
        "organization": TextEditingController(),
        "position": TextEditingController(),
        "from": TextEditingController(),
        "to": TextEditingController(),
      });
    });
  }

  void _removeExperienceField(int index) {
    setState(() {
      if (experienceList.length > 1) {
        experienceList.removeAt(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.purple,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          "Professional Experience",
          style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            color: Colors.purple,
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            child: const Text(
              "Add your Professional Experience",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  for (int i = 0; i < experienceList.length; i++)
                    _buildExperienceCard(i),

                  const SizedBox(height: 16),

                  // Add More Button
                  GestureDetector(
                    onTap: _addExperienceField,
                    child: Row(
                      children: const [
                        Icon(Icons.add_circle_outline, color: Colors.purple),
                        SizedBox(width: 8),
                        Text(
                          "Add More",
                          style: TextStyle(
                            color: Colors.purple,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Save Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () {
                        for (var exp in experienceList) {
                          print("Organization: ${exp["organization"]?.text}");
                          print("Position: ${exp["position"]?.text}");
                          print("From: ${exp["from"]?.text}");
                          print("To: ${exp["to"]?.text}");
                        }

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Professional Experience saved!")),
                        );
                      },
                      child: const Text(
                        "Save & Next",
                        style: TextStyle(fontSize: 16,color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceCard(int index) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: experienceList[index]["organization"],
              decoration: const InputDecoration(
                labelText: "Organization Name",
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: experienceList[index]["position"],
              decoration: const InputDecoration(
                labelText: "Job Position",
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: experienceList[index]["from"],
                    decoration: const InputDecoration(
                      labelText: "From (Year)",
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: experienceList[index]["to"],
                    decoration: const InputDecoration(
                      labelText: "To (Year)",
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
            if (index > 0)
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  icon: const Icon(Icons.remove_circle, color: Colors.red),
                  onPressed: () => _removeExperienceField(index),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
