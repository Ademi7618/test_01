import 'package:flutter/material.dart';
import 'package:test_01/main.dart';

class MyNameState extends State<MyName> {
  String name = "";
  bool isSent = false;

  final TextEditingController _controller = TextEditingController();

  void sendForm() {
    if (name.trim().isEmpty) return;

    setState(() {
      isSent = true;
      _controller.clear();
      name = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Обратная связь")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "Обратная связь",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Введите ваше имя и нажмите «Отправить»",
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 24),

            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Ваше имя",
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                name = value;
              },
            ),

            const SizedBox(height: 16),

            ElevatedButton(onPressed: sendForm, child: const Text("Отправить")),

            const SizedBox(height: 20),

            if (isSent)
              const Text(
                "Отправлено! Спасибо! ",
                style: TextStyle(
                  fontSize: 18,
                  color: Color.fromARGB(255, 76, 175, 150),
                  fontWeight: FontWeight.bold,
                ),
              ),
              //Простите но я не смогла  вывести на экран имя
          ],
        ),
      ),
    );
  }
}

