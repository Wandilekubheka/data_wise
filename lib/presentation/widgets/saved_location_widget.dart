import 'package:flutter/material.dart';

class SavedLocationWidget extends StatefulWidget {
  final String title;
  const SavedLocationWidget({super.key, required this.title});

  @override
  State<SavedLocationWidget> createState() => _SavedLocationWidgetState();
}

class _SavedLocationWidgetState extends State<SavedLocationWidget> {
  bool isEnabled = false;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(Icons.home, size: 32),
      title: Text(widget.title),
      subtitle: Text("Data saver is ${isEnabled ? "ON" : "OFF"}"),
      trailing: Switch(
        value: isEnabled,
        onChanged: (value) {
          setState(() {
            // updates saving data state
            isEnabled = value;
          });
        },
      ),
    );
  }
}
