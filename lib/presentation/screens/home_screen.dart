import 'package:data_wise/presentation/screens/add_location_screen.dart';
import 'package:data_wise/presentation/widgets/saved_location_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSavingData = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (builder) => AddLocationScreen()),
          );
        },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(title: const Text("data wise"), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 10,
            children: [
              Text(
                "Manage when to save data based on your location",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              "Data Saving Mode",
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                          Switch(
                            value: isSavingData,
                            onChanged: (value) {
                              setState(() {
                                // updates saving data state
                                isSavingData = !isSavingData;
                              });
                            },
                          ),
                        ],
                      ),
                      Text(
                        "Enabled automatically at Work",
                        style: TextStyle(color: Colors.green),
                      ),
                    ],
                  ),
                ),
              ),
              Card(
                color: Colors.white,

                child: ListView(
                  shrinkWrap: true,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Saved Location",
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    const SavedLocationWidget(title: "Home"),
                    const SavedLocationWidget(title: "Work"),
                    const SavedLocationWidget(title: "Custom Location"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
