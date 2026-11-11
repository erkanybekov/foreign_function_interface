import 'package:flutter/material.dart';

class MyCounter extends StatefulWidget {
  const MyCounter({super.key});

  @override
  State<MyCounter> createState() => _MyCounterState();
}

class _MyCounterState extends State<MyCounter> {
  int count = 0;

  void increment() => setState(() => count++);
  void decrement() => setState(() => count--);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Счётчик нажатий: $count'),
        TextButton(onPressed: increment, child: const Text('Increment')),
        TextButton(onPressed: decrement, child: const Text('Decrement')),
      ],
    );
  }
}