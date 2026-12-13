import 'package:flutter/material.dart';
import '../models/todo_item.dart';
import '../services/storage_service.dart';
import '../theme/app_colors.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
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
            Icon(
              Icons.checklist_rounded,
              size: 56,
              color: AppColors.textHint,
            ),
            SizedBox(height: 16),
            Text(
              'No study goals yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Tap + to add your first goal',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppColors.textHint),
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
        color: AppColors.card,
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
              color: todo.done ? AppColors.accent : AppColors.iconMuted,
            ),
          ),
          Expanded(
            child: Text(
              todo.title,
              style: TextStyle(
                fontSize: 16,
                color: todo.done ? AppColors.textHint : AppColors.textPrimary,
                decoration:
                    todo.done ? TextDecoration.lineThrough : TextDecoration.none,
                decorationColor: AppColors.textHint,
              ),
            ),
          ),
          IconButton(
            onPressed: () => _openDialog(index: index),
            icon: const Icon(Icons.edit_outlined, size: 20),
            color: AppColors.iconMuted,
          ),
          IconButton(
            onPressed: () => _delete(index),
            icon: const Icon(Icons.delete_outline_rounded, size: 20),
            color: AppColors.iconMuted,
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
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.onAccent,
        child: const Icon(Icons.add_rounded, size: 30),
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.accent),
            )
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
      backgroundColor: AppColors.card,
      title: Text(
        isNew ? 'New goal' : 'Edit goal',
        style: const TextStyle(color: AppColors.textPrimary),
      ),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        style: const TextStyle(color: AppColors.textPrimary),
        decoration: const InputDecoration(
          hintText: 'e.g. Finish DS unit 3',
          hintStyle: TextStyle(color: AppColors.textHint),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.mid),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.accent),
          ),
        ),
        onSubmitted: (value) => Navigator.of(context).pop(value),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          style: TextButton.styleFrom(foregroundColor: AppColors.accentSoft),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_controller.text),
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.accent,
            foregroundColor: AppColors.onAccent,
          ),
          child: const Text('Save'),
        ),
      ],
    );
  }
}