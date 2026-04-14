import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';
import '../../config/theme.dart';
import '../../models/task_model.dart';
import '../../providers/task_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_input.dart';

class TaskFormScreen extends StatefulWidget {
  final TaskModel? task;

  const TaskFormScreen({super.key, this.task});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _dueDateController = TextEditingController();

  TaskStatus _status = TaskStatus.pending;
  TaskPriority _priority = TaskPriority.medium;
  DateTime? _selectedDueDate;
  bool _isLoading = false;

  bool get isEditing => widget.task != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) {
      _titleController.text = widget.task!.title;
      _descriptionController.text = widget.task!.description ?? '';
      _status = widget.task!.status;
      _priority = widget.task!.priority;
      _selectedDueDate = widget.task!.dueDate;
      if (_selectedDueDate != null) {
        _dueDateController.text =
            DateFormat('MMM dd, yyyy').format(_selectedDueDate!);
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _dueDateController.dispose();
    super.dispose();
  }

  Future<void> _selectDueDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDueDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date != null) {
      setState(() {
        _selectedDueDate = date;
        _dueDateController.text = DateFormat('MMM dd, yyyy').format(date);
      });
    }
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final taskProvider = context.read<TaskProvider>();
    bool success;

    if (isEditing) {
      success = await taskProvider.updateTask(
        id: widget.task!.id!,
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        status: _status,
        priority: _priority,
        dueDate: _selectedDueDate,
      );
    } else {
      success = await taskProvider.createTask(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        status: _status,
        priority: _priority,
        dueDate: _selectedDueDate,
      );
    }

    setState(() => _isLoading = false);

    if (success) {
      if (mounted) {
        Navigator.pop(context);
        Fluttertoast.showToast(
          msg: isEditing
              ? 'Task updated successfully'
              : 'Task created successfully',
          backgroundColor: AppTheme.successColor,
          textColor: Colors.white,
        );
      }
    } else {
      Fluttertoast.showToast(
        msg: taskProvider.error ?? 'Operation failed',
        backgroundColor: AppTheme.errorColor,
        textColor: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Task' : 'Create Task'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomInput(
                controller: _titleController,
                label: 'Title',
                hint: 'Enter task title',
                prefixIcon: Iconsax.text,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Title is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              CustomInput(
                controller: _descriptionController,
                label: 'Description',
                hint: 'Enter task description (optional)',
                prefixIcon: Iconsax.document_text,
                maxLines: 4,
              ),
              const SizedBox(height: 20),
              Text(
                'Status',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 8),
              _buildStatusSelector(),
              const SizedBox(height: 20),
              Text(
                'Priority',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 8),
              _buildPrioritySelector(),
              const SizedBox(height: 20),
              CustomInput(
                controller: _dueDateController,
                label: 'Due Date (Optional)',
                hint: 'Select due date',
                prefixIcon: Iconsax.calendar,
                onTap: _selectDueDate,
              ),
              const SizedBox(height: 32),
              CustomButton(
                text: isEditing ? 'Update Task' : 'Create Task',
                onPressed: _handleSubmit,
                isLoading: _isLoading,
                icon: isEditing ? Iconsax.tick_circle : Iconsax.add_circle,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusSelector() {
    return Row(
      children: [
        _buildStatusChip('Pending', TaskStatus.pending),
        const SizedBox(width: 8),
        _buildStatusChip('In Progress', TaskStatus.inProgress),
        const SizedBox(width: 8),
        _buildStatusChip('Completed', TaskStatus.completed),
      ],
    );
  }

  Widget _buildStatusChip(String label, TaskStatus status) {
    final isSelected = _status == status;
    return Expanded(
      child: ChoiceChip(
        label: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: isSelected ? Colors.white : null,
          ),
        ),
        selected: isSelected,
        selectedColor: AppTheme.primaryColor,
        onSelected: (_) {
          setState(() => _status = status);
        },
      ),
    );
  }

  Widget _buildPrioritySelector() {
    return Row(
      children: [
        _buildPriorityChip('Low', TaskPriority.low, Colors.green),
        const SizedBox(width: 8),
        _buildPriorityChip('Medium', TaskPriority.medium, Colors.orange),
        const SizedBox(width: 8),
        _buildPriorityChip('High', TaskPriority.high, Colors.red),
      ],
    );
  }

  Widget _buildPriorityChip(String label, TaskPriority priority, Color color) {
    final isSelected = _priority == priority;
    return Expanded(
      child: ChoiceChip(
        label: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: isSelected ? Colors.white : null,
          ),
        ),
        selected: isSelected,
        selectedColor: color,
        onSelected: (_) {
          setState(() => _priority = priority);
        },
      ),
    );
  }
}
