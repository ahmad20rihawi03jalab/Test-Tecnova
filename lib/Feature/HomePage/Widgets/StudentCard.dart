import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart'; // استيراد المكتبة
import '../Data/StudentModel.dart';

class StudentCard extends StatelessWidget {
  final StudentModel student;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const StudentCard({
    super.key,
    required this.student,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: ValueKey(student.id),

      endActionPane: ActionPane(
        motion: const BehindMotion(),
        extentRatio: 0.4,
        children: [
          CustomSlidableAction(
            onPressed: (context) => onEdit(),
            backgroundColor: const Color.fromARGB(255, 3, 110, 197),
            foregroundColor: Colors.white,
            child: Icon(Icons.edit, size: 30, color: Colors.white),
          ),
          CustomSlidableAction(
            onPressed: (context) => onDelete(),
            backgroundColor: const Color.fromARGB(255, 176, 17, 5),
            foregroundColor: Colors.white,
            child: Icon(Icons.delete, size: 30, color: Colors.white),
          ),
        ],
      ),

      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 2),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
              child: Text(
                student.name[0].toUpperCase(),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).primaryColor,
                ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    student.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "ID: ${student.id}",
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                  Text(
                    "Major: ${student.major}",
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                  Text(
                    "Email: ${student.email}",
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
