import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final List<Map<String, String>> classes = [
    {'class': 'Yoga', 'schedule': 'Monday – 8:00 AM'},
    {'class': 'Zumba', 'schedule': 'Wednesday – 6:00 PM'},
    {'class': 'Pilates', 'schedule': 'Friday – 7:00 AM'},
    {'class': 'Spin Class', 'schedule': 'Saturday – 9:00 AM'},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ListCycle Activity',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Classes'),
          backgroundColor: Colors.teal,
        ),
        body: ListView.builder(
          itemCount: classes.length,
          itemBuilder: (context, index) {
            final item = classes[index];
            final className = item['class']!;
            final schedule = item['schedule']!;

            // We now pass the functions as parameters to the reusable widget
            return ClassCard(
              className: className,
              schedule: schedule,
              onBook: (String bookedClass) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('You booked $bookedClass class!')),
                );
              },
              onSelect: (String selectedClass, String time) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('You selected $selectedClass – $time.'),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

/// A reusable widget that accepts function parameters (callbacks)
class ClassCard extends StatelessWidget {
  final String className;
  final String schedule;
  final void Function(String) onBook;
  final void Function(String, String) onSelect;

  const ClassCard({
    Key? key,
    required this.className,
    required this.schedule,
    required this.onBook,
    required this.onSelect,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        leading: const Icon(Icons.fitness_center),
        title: Text(
          className,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Text(schedule),
        trailing: ElevatedButton(
          onPressed: () => onBook(className), // function passed as parameter
          child: const Text('Book'),
        ),
        onTap: () => onSelect(className, schedule), // another passed function
      ),
    );
  }
}
