import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fruits List App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      home: const FruitsListScreen(),
    );
  }
}

class FruitsListScreen extends StatefulWidget {
  const FruitsListScreen({super.key});

  @override
  State<FruitsListScreen> createState() => _FruitsListScreenState();
}

class _FruitsListScreenState extends State<FruitsListScreen> {
  final List<String> fruits = [
    'Apple',
    'Banana',
    'Orange',
    'Mango',
    'Grapes',
  ];

  final TextEditingController _fruitController = TextEditingController();

  void _addFruit() {
    String newFruit = _fruitController.text.trim();
    if (newFruit.isNotEmpty) {
      setState(() {
        fruits.add(newFruit);
      });
      _fruitController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fruits List'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Input field
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _fruitController,
                    decoration: const InputDecoration(
                      labelText: 'Add a new fruit',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _addFruit,
                  child: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Fruits List
            Expanded(
              child: ListView.builder(
                itemCount: fruits.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    child: ListTile(
                      title: Text(fruits[index]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
