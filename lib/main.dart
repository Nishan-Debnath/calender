import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

void main() => runApp(
  MaterialApp(home: SimpleCalendar(), debugShowCheckedModeBanner: false),
);

class SimpleCalendar extends StatefulWidget {
  const SimpleCalendar({super.key});

  @override
  _SimpleCalendarState createState() => _SimpleCalendarState();
}

class _SimpleCalendarState extends State<SimpleCalendar> {
  // 1. Setup variables to track the date and our notes
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  // This "Map" stores our notes. The Key is the Date, the Value is a List of notes.
  Map<DateTime, List<String>> myNotes = {};

  // A controller to grab text from our input box
  final TextEditingController _noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ghop Ghop Calendar')),
      body: Column(
        children: [
          // THE CALENDAR WIDGET
          TableCalendar(
            firstDay: DateTime.utc(2024, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),

            // When you click a day...
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
          ),

          const SizedBox(height: 20),

          // SHOW THE NOTES FOR THE SELECTED DAY
          Expanded(
            child: ListView(
              children: _getNotesForDay(_selectedDay ?? _focusedDay)
                  .map(
                    (note) => ListTile(
                      leading: Icon(Icons.check, color: Colors.green),
                      title: Text(note),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),

      // FLOATING BUTTON TO ADD A NOTE
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () => _showAddNoteDialog(),
      ),
    );
  }

  // Helper function to get notes from our Map
  List<String> _getNotesForDay(DateTime day) {
    return myNotes[day] ?? [];
  }

  // This opens a small popup window to type your note
  void _showAddNoteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Add Note"),
        content: TextField(controller: _noteController),
        actions: [
          TextButton(
            child: Text("Save"),
            onPressed: () {
              if (_noteController.text.isEmpty) return;

              setState(() {
                if (myNotes[_selectedDay] != null) {
                  myNotes[_selectedDay!]!.add(_noteController.text);
                } else {
                  myNotes[_selectedDay!] = [_noteController.text];
                }
              });

              _noteController.clear();
              Navigator.pop(context); // Close the popup
            },
          ),
        ],
      ),
    );
  }
}
