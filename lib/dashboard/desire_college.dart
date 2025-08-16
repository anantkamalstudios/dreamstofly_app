import 'package:flutter/material.dart';

class DesireCollegesPage extends StatefulWidget {
  const DesireCollegesPage({Key? key}) : super(key: key);

  @override
  State<DesireCollegesPage> createState() => _DesireCollegesPageState();
}

class _DesireCollegesPageState extends State<DesireCollegesPage> {
  List<TextEditingController> collegeControllers = [TextEditingController()];

  void _addCollegeField() {
    setState(() {
      collegeControllers.add(TextEditingController());
    });
  }

  void _removeCollegeField(int index) {
    setState(() {
      if (collegeControllers.length > 1) {
        collegeControllers.removeAt(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.purple,
        elevation: 0,
        title: const Text(
          "Desire Colleges",
          style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          Container(
            color: Colors.purple,
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            child: const Text(
              "Enter Desire Colleges",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  for (int i = 0; i < collegeControllers.length; i++)
                    _buildCollegeField(i),

                  const SizedBox(height: 16),

                  // Add More Button
                  GestureDetector(
                    onTap: _addCollegeField,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: const [
                        Icon(Icons.add_circle_outline, color: Colors.purple),
                        SizedBox(width: 8),
                        Text(
                          "Add More",
                          style: TextStyle(
                            color: Colors.purple,
                            fontWeight: FontWeight.bold,
                          ),
                        )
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
                        List<String> colleges = collegeControllers
                            .map((c) => c.text.trim())
                            .where((c) => c.isNotEmpty)
                            .toList();
                        print("Selected Colleges: $colleges");

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content:
                              Text("Desire colleges saved successfully!")),
                        );
                      },
                      child: const Text(
                        "Save & Next",
                        style: TextStyle(fontSize: 16,color:Colors.white),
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

  Widget _buildCollegeField(int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: collegeControllers[index],
              decoration: InputDecoration(
                labelText: "College ${index + 1}",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                isDense: true,
              ),
            ),
          ),
          if (index > 0)
            IconButton(
              icon: const Icon(Icons.remove_circle, color: Colors.red),
              onPressed: () => _removeCollegeField(index),
            ),
        ],
      ),
    );
  }
}
