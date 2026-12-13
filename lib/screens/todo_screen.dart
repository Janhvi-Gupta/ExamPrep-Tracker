import 'package:flutter/material.dart';
import '../models/todo_item.dart';
import '../services/storage_service.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  static const _green = Color(0xFF66BB6A);
  static const _card = Color(0xFF1E1E1E);

  List<TodoItem> _todos = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final todos = await StorageService.getTodos();
    if (!mounted) return;
    setState(() {
      _todos = todos;
      _loading = false;
    });
  }

  Future<void> _save() {
    return StorageService.saveTodos(_todos);
  }

  void _toggle(int index) {
    setState(() {
      _todos[index].done = !_todos[index].done;
    });
    _save();
  }

  void _delete(int index) {
    setState(() {
      _todos.removeAt(index);
    });
    _save();
  }

  Future<void> _openDialog({int? index}) async {
    final result = await showDialog<String>(
      context: context,
      builder: (_) => _TodoDialog(
        initialText: index == null ? '' : _todos[index].title,
      ),
    );

    if (result == null || result.trim().isEmpty) return;

    setState(() {
      if (index == null) {
        _todos.add(TodoItem(title: result.trim()));
      } else {
        _todos[index].title = result.trim();
      }
    });
    _save();
  }

  Widget _emptyState() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.checklist_rounded, size: 56, color: Colors.white24),
            SizedBox(height: 16),
            Text(
              'No study goals yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.white70,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Tap + to add your first goal',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.white38),
            ),
          ],
        ),
      ),
    );
  }

  Widget _todoTile(int index) {
    final todo = _todos[index];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => _toggle(index),
            icon: Icon(
              todo.done
                  ? Icons.check_box_rounded
                  : Icons.check_box_outline_blank_rounded,
              color: todo.done ? _green : Colors.white54,
            ),
          ),
          Expanded(
            child: Text(
              todo.title,
              style: TextStyle(
                fontSize: 16,
                color: todo.done ? Colors.white38 : Colors.white,
                decoration:
                    todo.done ? TextDecoration.lineThrough : TextDecoration.none,
                decorationColor: Colors.white38,
              ),
            ),
          ),
          IconButton(
            onPressed: () => _openDialog(index: index),
            icon: const Icon(Icons.edit_outlined, size: 20),
            color: Colors.white54,
          ),
          IconButton(
            onPressed: () => _delete(index),
            icon: const Icon(Icons.delete_outline_rounded, size: 20),
            color: Colors.white54,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openDialog(),
        backgroundColor: _green,
        foregroundColor: Colors.black,
        child: const Icon(Icons.add_rounded, size: 30),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: _green))
          : _todos.isEmpty
              ? _emptyState()
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                  itemCount: _todos.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, index) => _todoTile(index),
                ),
    );
  }
}

class _TodoDialog extends StatefulWidget {
  final String initialText;

  const _TodoDialog({required this.initialText});

  @override
  State<_TodoDialog> createState() => _TodoDialogState();
}

class _TodoDialogState extends State<_TodoDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isNew = widget.initialText.isEmpty;
    return AlertDialog(
      backgroundColor: const Color(0xFF1E1E1E),
      title: Text(isNew ? 'New goal' : 'Edit goal'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        decoration: const InputDecoration(
          hintText: 'e.g. Finish DS unit 3',
          hintStyle: TextStyle(color: Colors.white38),
        ),
        onSubmitted: (value) => Navigator.of(context).pop(value),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_controller.text),
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFF66BB6A),
            foregroundColor: Colors.black,
          ),
          child: const Text('Save'),
        ),
      ],
    );
  }
}