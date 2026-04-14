import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';
import '../models/task_model.dart';
import '../config/theme.dart';

class TaskCard extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const TaskCard({
    super.key,
    required this.task,
    required this.onTap,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      task.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        decoration: task.status == TaskStatus.completed
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                  ),
                  _buildPriorityBadge(context),
                ],
              ),
              if (task.description != null && task.description!.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  task.description!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.textTheme.bodySmall?.color,
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Row(
                children: [
                  _buildStatusChip(context),
                  const SizedBox(width: 8),
                  if (task.dueDate != null) ...[
                    Icon(
                      Iconsax.calendar,
                      size: 16,
                      color: _getDueDateColor(context),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      DateFormat('MMM dd, yyyy').format(task.dueDate!),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: _getDueDateColor(context),
                      ),
                    ),
                  ],
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Iconsax.edit, size: 20),
                    onPressed: onEdit,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Iconsax.trash, size: 20),
                    onPressed: onDelete,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    color: AppTheme.errorColor,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusChip(BuildContext context) {
    Color color;
    String label;

    switch (task.status) {
      case TaskStatus.pending:
        color = AppTheme.warningColor;
        label = 'Pending';
        break;
      case TaskStatus.inProgress:
        color = AppTheme.primaryColor;
        label = 'In Progress';
        break;
      case TaskStatus.completed:
        color = AppTheme.successColor;
        label = 'Completed';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildPriorityBadge(BuildContext context) {
    IconData icon;
    Color color;

    switch (task.priority) {
      case TaskPriority.low:
        icon = Iconsax.arrow_down;
        color = Colors.green;
        break;
      case TaskPriority.medium:
        icon = Iconsax.minus;
        color = Colors.orange;
        break;
      case TaskPriority.high:
        icon = Iconsax.arrow_up;
        color = Colors.red;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, size: 16, color: color),
    );
  }

  Color _getDueDateColor(BuildContext context) {
    if (task.dueDate == null) return Theme.of(context).textTheme.bodySmall!.color!;

    final now = DateTime.now();
    final dueDate = task.dueDate!;

    if (task.status == TaskStatus.completed) {
      return AppTheme.successColor;
    } else if (dueDate.isBefore(now)) {
      return AppTheme.errorColor;
    } else if (dueDate.difference(now).inDays <= 2) {
      return AppTheme.warningColor;
    }

    return Theme.of(context).textTheme.bodySmall!.color!;
  }
}
