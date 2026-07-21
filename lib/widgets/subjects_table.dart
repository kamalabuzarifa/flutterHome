import 'package:flutter/material.dart';

class SubjectsTable extends StatelessWidget {
  const SubjectsTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildTableCell('Subject', Colors.amber),
              _buildTableCell('Subject hours', Colors.amber),
            ],
          ),
          // Data Row 1
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildTableCell('Subject 1', Colors.grey),
              _buildTableCell('2 hours', Colors.grey),
            ],
          ),
          // Data Row 2
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildTableCell('Subject 2', Colors.grey),
              _buildTableCell('3 hours', Colors.grey),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTableCell(String text, Color color) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.all(4),
      color: color,
      child: Align(
        alignment: Alignment.centerLeft, // ← محاذاة النص لليسار
        child: Text(text),
      ),
    );
  }
}
