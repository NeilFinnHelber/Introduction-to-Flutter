import 'package:material_ui/material_ui.dart';

class NameForm extends StatefulWidget {
  const NameForm({super.key});

  @override
  State<NameForm> createState() => _NameFormState();
}

class _NameFormState extends State<NameForm> {
  final _controller = TextEditingController();
  String _greeting = '';

  @override
  void dispose() {
    // Do not forget this one.
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _controller,
          decoration: const InputDecoration(labelText: 'Your name'),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () => setState(() => _greeting = 'Hi ${_controller.text}'),
          child: const Text('Greet'),
        ),
        Text(_greeting),
      ],
    );
  }
}
