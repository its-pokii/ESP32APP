import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MedicoApp());
}

class MedicoApp extends StatelessWidget {
  const MedicoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Medico",
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedBox = "Box 1";
  TimeOfDay selectedTime = TimeOfDay.now();

  Future<void> pickTime() async {
    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );

    if (time != null) {
      setState(() {
        selectedTime = time;
      });
    }
  }

  Future<void> sendReminder() async {
    String time =
        "${selectedTime.hour}:${selectedTime.minute}";

    String message =
        "$selectedBox|$time";

    await http.get(
      Uri.parse(
        "http://192.168.1.50/reminder?data=$message",
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Reminder Sent Successfully"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FA),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: const Text(
          "Medico",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const SizedBox(height: 20),

            const Text(
              "Select Medicine Box",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
              ),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),

              child: DropdownButton<String>(
                value: selectedBox,
                isExpanded: true,
                underline: Container(),

                items: const [
                  DropdownMenuItem(
                    value: "Box 1",
                    child: Text("Box 1"),
                  ),
                  DropdownMenuItem(
                    value: "Box 2",
                    child: Text("Box 2"),
                  ),
                  DropdownMenuItem(
                    value: "Box 3",
                    child: Text("Box 3"),
                  ),
                ],

                onChanged: (value) {
                  setState(() {
                    selectedBox = value!;
                  });
                },
              ),
            ),

            const SizedBox(height: 40),

            const Text(
              "Reminder Time",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            GestureDetector(
              onTap: pickTime,

              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),

                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  children: [

                    const Icon(
                      Icons.access_time,
                      color: Colors.white,
                      size: 40,
                    ),

                    const SizedBox(height: 10),

                    Text(
                      selectedTime.format(context),

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 60,

              child: ElevatedButton(
                onPressed: sendReminder,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),

                child: const Text(
                  "Save Reminder",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}