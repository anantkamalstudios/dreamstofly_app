import 'package:flutter/material.dart';

class EducationDetailsPage extends StatefulWidget {
  const EducationDetailsPage({Key? key}) : super(key: key);

  @override
  State<EducationDetailsPage> createState() => _EducationDetailsPageState();
}

class _EducationDetailsPageState extends State<EducationDetailsPage> {
  String? entranceExam; // "Yes", "No", "Booked"

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.purple,
        title: const Text("Education Details",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Graduation Details
            _buildGraduationDetails(),

            const SizedBox(height: 12),

            // 12th Educational Details
            _build12thDetails(),

            const SizedBox(height: 12),

            // 10th Educational Details
            _build10thDetails(),

            const SizedBox(height: 12),

            // Entrance Exam Question
            _buildEntranceExamSection(),

            const SizedBox(height: 20),

            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Education details saved!")),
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
    );
  }

  // Graduation Details Section
  Widget _buildGraduationDetails() {
    return ExpansionTile(
      title: const Text("Graduation Details",
          style: TextStyle(fontWeight: FontWeight.bold)),
      children: [
        _textField("Institute Name"),
        _textField("Passing Year"),
        _textField("Grading System"),
        _textField("Percentage/CGPA"),
        _textField("Graduation Course"),
      ],
    );
  }

  // 12th Details Section
  Widget _build12thDetails() {
    return ExpansionTile(
      title: const Text("12th Educational Details",
          style: TextStyle(fontWeight: FontWeight.bold)),
      children: [
        _textField("School Name"),
        _textField("City"),
        _textField("12th Passing Year"),
        _textField("Grading System"),
        _textField("Board"),
        _textField("Stream of Study"),
      ],
    );
  }

  // 10th Details Section
  Widget _build10thDetails() {
    return ExpansionTile(
      title: const Text("10th Educational Details",
          style: TextStyle(fontWeight: FontWeight.bold)),
      children: [
        _textField("School Name"),
        _textField("City"),
        _textField("10th Passing Year"),
        _textField("Grading System"),
        _textField("Board"),
      ],
    );
  }

  // Entrance Exam Section
  Widget _buildEntranceExamSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Have you appeared or scheduled for any entrance exams?",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Row(
          children: [
            Radio<String>(
              value: "Yes",
              groupValue: entranceExam,
              onChanged: (value) => setState(() => entranceExam = value),
            ),
            const Text("Yes"),
            Radio<String>(
              value: "No",
              groupValue: entranceExam,
              onChanged: (value) => setState(() => entranceExam = value),
            ),
            const Text("No"),
            Radio<String>(
              value: "Booked",
              groupValue: entranceExam,
              onChanged: (value) => setState(() => entranceExam = value),
            ),
            const Text("Booked"),
          ],
        ),
      ],
    );
  }

  // Common TextField Widget
  Widget _textField(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: TextField(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          isDense: true,
        ),
      ),
    );
  }
}
