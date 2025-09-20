/// Defines the priority levels for a task based on the Eisenhower Matrix.
enum TaskPriority {
  /// Eisenhower Matrix: Urgent and Important. Action: Do.
  doFirst(1),

  /// Eisenhower Matrix: Not Urgent but Important. Action: Schedule.
  schedule(2),

  /// Eisenhower Matrix: Urgent but Not Important. Action: Delegate.
  delegate(3),

  /// Eisenhower Matrix: Not Urgent and Not Important. Action: Eliminate.
  eliminate(4);

  const TaskPriority(this.value);

  final int value;

  /// Creates a [TaskPriority] from an integer value.
  /// Throws an [ArgumentError] if the value is not valid.
  factory TaskPriority.fromValue(int value) {
    return values.firstWhere(
      (e) => e.value == value,
      orElse: () => throw ArgumentError('Invalid priority value: $value'),
    );
  }
}
