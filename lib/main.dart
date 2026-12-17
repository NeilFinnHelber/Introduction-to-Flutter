import 'package:material_ui/material_ui.dart';

import 'examples/counter.dart';
import 'examples/homework_tracker.dart';
import 'examples/name_form.dart';
import 'examples/navigation.dart';
import 'examples/profile_line.dart';
import 'examples/todo_loading.dart';

void main() => runApp(const ExamplesApp());

class ExamplesApp extends StatelessWidget {
  const ExamplesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Examples',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const MenuScreen(),
    );
  }
}

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  // If you write your own example, just add it to this list.
  static const Map<String, Widget> examples = {
    'Counter': ExamplePage(title: 'Counter', child: Counter()),
    'Layout': ExamplePage(title: 'Layout', child: ProfileLine()),
    'Navigation': ExamplePage(title: 'Navigation', child: OpenDetailsButton()),
    'Text input': ExamplePage(title: 'Text input', child: NameForm()),
    'Homework tracker': HomeScreen(),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Examples')),
      body: ListView(
        children: [
          for (final entry in examples.entries)
            ListTile(
              title: Text(entry.key),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(builder: (_) => entry.value),
              ),
            ),
        ],
      ),
    );
  }
}

// Gives the small examples an app bar, so we do not repeat it in every file.
class ExamplePage extends StatelessWidget {
  const ExamplePage({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(padding: const EdgeInsets.all(16), child: child),
    );
  }
}
