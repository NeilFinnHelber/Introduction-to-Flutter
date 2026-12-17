import 'package:material_ui/material_ui.dart';

// One entry of our list.
class Task {
  Task(this.title);

  final String title;
  bool done = false;
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> _tasks = [];

  Future<void> _addTask() async {
    final title = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const AddTaskScreen()),
    );
    if (title != null && title.isNotEmpty) {
      setState(() => _tasks.add(Task(title)));
    }
  }

  @override
  Widget build(BuildContext context) {
    // Counted on every build, so it is always correct.
    final open = _tasks.where((t) => !t.done).length;

    return Scaffold(
      appBar: AppBar(title: Text('Homework ($open open)')),
      body: _tasks.isEmpty
          ? const Center(child: Text('Nothing to do. Enjoy it!'))
          : ListView.builder(
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                final task = _tasks[index];
                return Dismissible(
                  // Without a key Flutter could mix up the entries.
                  key: ObjectKey(task),
                  onDismissed: (_) => setState(() => _tasks.remove(task)),
                  background: const ColoredBox(color: Colors.red),
                  child: CheckboxListTile(
                    title: Text(task.title),
                    value: task.done,
                    onChanged: (value) =>
                        setState(() => task.done = value ?? false),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTask,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() => Navigator.pop(context, _controller.text.trim());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New homework')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Task'),
              onSubmitted: (_) => _save(),
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: _save, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}
