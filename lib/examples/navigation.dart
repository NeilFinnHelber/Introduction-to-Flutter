import 'package:material_ui/material_ui.dart';

class OpenDetailsButton extends StatelessWidget {
  const OpenDetailsButton({super.key});

  Future<void> _openDetails(BuildContext context) async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const DetailScreen()),
    );
    // This is null if you just press the back button.
    debugPrint('Returned: $result');
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FilledButton(
        onPressed: () => _openDetails(context),
        child: const Text('Open details'),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Details')),
      body: Center(
        child: FilledButton(
          onPressed: () => Navigator.pop(context, 'done'),
          child: const Text('Finish'),
        ),
      ),
    );
  }
}
