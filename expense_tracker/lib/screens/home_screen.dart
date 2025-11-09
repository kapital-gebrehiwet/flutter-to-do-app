// Home Screen - Main screen with todo list, search, filters, and statistics
import 'package:flutter/material.dart';
import '../models/todo_model.dart';
import '../services/todo_service.dart';
import '../widgets/todo_card.dart';
import '../widgets/todo_form_dialog.dart';
import 'stats_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TodoService _todoService = TodoService();
  List<TodoModel> _allTodos = [];
  List<TodoModel> _filteredTodos = [];
  String _searchQuery = '';
  TodoFilter _currentFilter = TodoFilter.all;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTodos();
  }

  Future<void> _loadTodos() async {
    setState(() => _isLoading = true);
    final todos = await _todoService.loadTodos();
    setState(() {
      _allTodos = todos;
      _isLoading = false;
    });
    _applyFilters();
  }

  Future<void> _saveTodos() async {
    await _todoService.saveTodos(_allTodos);
    _applyFilters();
  }

  // Helper method to check if a date is overdue (compares only date, not time)
  // Overdue means: due date is in the PAST (before today)
  // Example: Today is Nov 8, due date Nov 7 = OVERDUE ✅
  //          Today is Nov 8, due date Nov 8 = NOT OVERDUE (due today)
  //          Today is Nov 8, due date Nov 22 = NOT OVERDUE (future date)
  bool _isOverdue(DateTime? dueDate, bool isCompleted) {
    if (dueDate == null || isCompleted) return false;
    
    // Get today's date at midnight (00:00:00) in local time
    final now = DateTime.now();
    final todayDate = DateTime(now.year, now.month, now.day);
    
    // Get due date at midnight (00:00:00) - normalize to local time
    final dueDateOnly = DateTime(dueDate.year, dueDate.month, dueDate.day);
    
    // Overdue ONLY if due date is BEFORE today (past date)
    // isBefore returns true only if dueDateOnly < todayDate
    return dueDateOnly.isBefore(todayDate);
  }

  void _applyFilters() {
    setState(() {
      _filteredTodos = _allTodos.where((todo) {
        // Search filter
        final matchesSearch = _searchQuery.isEmpty ||
            todo.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            todo.description.toLowerCase().contains(_searchQuery.toLowerCase());

        // Status filter
        final matchesFilter = switch (_currentFilter) {
          TodoFilter.all => true,
          TodoFilter.active => !todo.isCompleted,
          TodoFilter.completed => todo.isCompleted,
          TodoFilter.overdue => _isOverdue(todo.dueDate, todo.isCompleted),
        };

        return matchesSearch && matchesFilter;
      }).toList();

      // Sort: High priority first, then by due date, then by creation date
      _filteredTodos.sort((a, b) {
        if (a.priority != b.priority) {
          return b.priority.index.compareTo(a.priority.index);
        }
        if (a.dueDate != null && b.dueDate != null) {
          return a.dueDate!.compareTo(b.dueDate!);
        }
        if (a.dueDate != null) return -1;
        if (b.dueDate != null) return 1;
        return b.createdAt.compareTo(a.createdAt);
      });
    });
  }

  void _addTodo(TodoModel todo) {
    setState(() {
      _allTodos.add(todo);
    });
    _saveTodos();
  }

  void _updateTodo(TodoModel updatedTodo) {
    setState(() {
      final index = _allTodos.indexWhere((t) => t.id == updatedTodo.id);
      if (index != -1) {
        _allTodos[index] = updatedTodo;
      }
    });
    _saveTodos();
  }

  void _deleteTodo(String id) {
    setState(() {
      _allTodos.removeWhere((t) => t.id == id);
    });
    _saveTodos();
  }

  void _toggleTodo(String id) {
    setState(() {
      final index = _allTodos.indexWhere((t) => t.id == id);
      if (index != -1) {
        _allTodos[index] = _allTodos[index].copyWith(
          isCompleted: !_allTodos[index].isCompleted,
          completedAt: !_allTodos[index].isCompleted
              ? DateTime.now()
              : null,
        );
      }
    });
    _saveTodos();
  }

  void _showTodoDialog([TodoModel? todo]) {
    showDialog(
      context: context,
      builder: (context) => TodoFormDialog(
        todo: todo,
        onSubmit: (newTodo) {
          if (todo == null) {
            _addTodo(newTodo);
          } else {
            _updateTodo(newTodo);
          }
        },
      ),
    );
  }

  void _showDeleteAllDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete All Completed?'),
        content: const Text(
          'This will permanently delete all completed todos. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _allTodos.removeWhere((t) => t.isCompleted);
              });
              _saveTodos();
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeCount = _allTodos.where((t) => !t.isCompleted).length;
    final completedCount = _allTodos.where((t) => t.isCompleted).length;
    final overdueCount = _allTodos.where((t) => 
        _isOverdue(t.dueDate, t.isCompleted)).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo App'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.analytics),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => StatsScreen(todos: _allTodos),
                ),
              );
            },
            tooltip: 'Statistics',
          ),
          if (completedCount > 0)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              onPressed: _showDeleteAllDialog,
              tooltip: 'Delete completed',
            ),
        ],
      ),
      body: Column(
        children: [
          // Statistics Cards
          Container(
            padding: const EdgeInsets.all(16),
            color: Theme.of(context).colorScheme.primaryContainer,
            child: Row(
              children: [
                _StatCard(
                  label: 'Active',
                  value: activeCount.toString(),
                  color: Colors.blue,
                  icon: Icons.pending_actions,
                ),
                const SizedBox(width: 12),
                _StatCard(
                  label: 'Completed',
                  value: completedCount.toString(),
                  color: Colors.green,
                  icon: Icons.check_circle,
                ),
                const SizedBox(width: 12),
                _StatCard(
                  label: 'Overdue',
                  value: overdueCount.toString(),
                  color: Colors.red,
                  icon: Icons.warning,
                ),
              ],
            ),
          ),

          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search todos...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            _searchQuery = '';
                          });
                          _applyFilters();
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
                _applyFilters();
              },
            ),
          ),

          // Filter Chips
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _FilterChip(
                  label: 'All',
                  filter: TodoFilter.all,
                  currentFilter: _currentFilter,
                  count: _allTodos.length,
                  onTap: () {
                    setState(() {
                      _currentFilter = TodoFilter.all;
                    });
                    _applyFilters();
                  },
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Active',
                  filter: TodoFilter.active,
                  currentFilter: _currentFilter,
                  count: activeCount,
                  onTap: () {
                    setState(() {
                      _currentFilter = TodoFilter.active;
                    });
                    _applyFilters();
                  },
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Completed',
                  filter: TodoFilter.completed,
                  currentFilter: _currentFilter,
                  count: completedCount,
                  onTap: () {
                    setState(() {
                      _currentFilter = TodoFilter.completed;
                    });
                    _applyFilters();
                  },
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Overdue',
                  filter: TodoFilter.overdue,
                  currentFilter: _currentFilter,
                  count: overdueCount,
                  onTap: () {
                    setState(() {
                      _currentFilter = TodoFilter.overdue;
                    });
                    _applyFilters();
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Todo List
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _filteredTodos.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _searchQuery.isNotEmpty
                                  ? Icons.search_off
                                  : Icons.task_alt,
                              size: 64,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _searchQuery.isNotEmpty
                                  ? 'No todos found'
                                  : 'No todos yet!\nTap + to add one',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: _loadTodos,
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: _filteredTodos.length,
                          itemBuilder: (context, index) {
                            final todo = _filteredTodos[index];
                            return TodoCard(
                              todo: todo,
                              onTap: () => _showTodoDialog(todo),
                              onToggle: () => _toggleTodo(todo.id),
                              onDelete: () => _deleteTodo(todo.id),
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showTodoDialog(),
        icon: const Icon(Icons.add),
        label: const Text('Add Todo'),
      ),
    );
  }
}

enum TodoFilter { all, active, completed, overdue }

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final TodoFilter filter;
  final TodoFilter currentFilter;
  final int count;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.filter,
    required this.currentFilter,
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = filter == currentFilter;
    return FilterChip(
      label: Text('$label ($count)'),
      selected: isSelected,
      onSelected: (_) => onTap(),
      selectedColor: Theme.of(context).colorScheme.primaryContainer,
      checkmarkColor: Theme.of(context).colorScheme.primary,
    );
  }
}

