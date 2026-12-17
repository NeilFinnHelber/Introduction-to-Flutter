import 'package:material_ui/material_ui.dart';

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FilledButton(
        // Try it without setState, the number on the screen will not change.
        onPressed: () => setState(() => _count++),
        child: Text('Clicked $_count times'),
      ),
    );
  }
}
