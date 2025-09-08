class MigrationsV1 {
  static List<String> get initialTables => [
    _createProjectsTable,
    _createWorkPlansTable,
    _createTaskTemplatesTable,
    _createSubtaskTemplatesTable,
    _createTasksTable,
    _createSubtasksTable,
    _createTagsTable,
    _createTaskTemplateTagsTable,
    _createTaskTagsTable,
    _createNotesTable,
    _createAttachmentsTable,
    _createRecurrenceExceptionsTable,
    ..._initialIndexes,
  ];

  static const List<String> _initialIndexes = [
    'CREATE INDEX IF NOT EXISTS idx_task_templates_project_id ON TaskTemplates(project_id);',
    'CREATE INDEX IF NOT EXISTS idx_tasks_project_id ON Tasks(project_id);',
    'CREATE INDEX IF NOT EXISTS idx_subtask_templates_task_template_id ON SubtaskTemplates(taskTemplateId);',
    'CREATE INDEX IF NOT EXISTS idx_tasks_task_template_id ON Tasks(task_template_id);',
    'CREATE INDEX IF NOT EXISTS idx_tasks_workplan_id ON Tasks(workplan_id);',
    'CREATE INDEX IF NOT EXISTS idx_subtasks_task_id ON Subtasks(taskId);',
    'CREATE INDEX IF NOT EXISTS idx_task_template_tags_tag_id ON TaskTemplateTags(tagId);',
    'CREATE INDEX IF NOT EXISTS idx_task_tags_tag_id ON TaskTags(tagId);',
    'CREATE INDEX IF NOT EXISTS idx_attachments_note_id ON Attachments(noteId);',
    'CREATE INDEX IF NOT EXISTS idx_tasks_date ON Tasks(date);',
    'CREATE INDEX IF NOT EXISTS idx_tasks_was_deleted ON Tasks(wasDeleted);',
    'CREATE INDEX IF NOT EXISTS idx_notes_note_group_id ON Notes(noteGroupId);',
    'CREATE INDEX IF NOT EXISTS idx_task_templates_filters ON TaskTemplates(is_active, isScheduled);',
    'CREATE INDEX IF NOT EXISTS idx_recurrence_exceptions_task_template_id ON RecurrenceExceptions(task_template_id);',
  ];

  static const String _createProjectsTable = '''
  CREATE TABLE Projects (
      id TEXT PRIMARY KEY,
      name TEXT NOT NULL UNIQUE,
      color INTEGER
  );
  ''';

  static const String _createWorkPlansTable = '''
  CREATE TABLE WorkPlans (
      id TEXT PRIMARY KEY,
      month_year TEXT NOT NULL UNIQUE,
      status TEXT NOT NULL CHECK(status IN ('active', 'closed'))
  );
  ''';

  static const String _createTaskTemplatesTable = '''
  CREATE TABLE TaskTemplates (
      id TEXT PRIMARY KEY,
      project_id TEXT,
      note_group_id TEXT NOT NULL,
      title TEXT NOT NULL,
      description TEXT,
      rrule TEXT,
      date TEXT NOT NULL,
      startTime TEXT,
      endTime TEXT,
      location TEXT,
      color INTEGER,
      isScheduled INTEGER NOT NULL DEFAULT 0,
      is_active INTEGER NOT NULL DEFAULT 1,
      FOREIGN KEY (project_id) REFERENCES Projects(id) ON DELETE SET NULL
  );
  ''';

  static const String _createSubtaskTemplatesTable = '''
  CREATE TABLE SubtaskTemplates (
      id TEXT PRIMARY KEY,
      taskTemplateId TEXT NOT NULL,
      content TEXT NOT NULL,
      position INTEGER NOT NULL,
      FOREIGN KEY (taskTemplateId) REFERENCES TaskTemplates(id) ON DELETE CASCADE
  );
  ''';

  static const String _createTasksTable = '''
  CREATE TABLE Tasks (
      id TEXT PRIMARY KEY,
      task_template_id TEXT,
      project_id TEXT,
      workplan_id TEXT,
      note_group_id TEXT NOT NULL,
      title TEXT NOT NULL,
      description TEXT,
      date TEXT NOT NULL,
      startTime TEXT,
      endTime TEXT,
      location TEXT,
      color INTEGER,
      isCompleted INTEGER NOT NULL DEFAULT 0,
      wasAdded INTEGER NOT NULL DEFAULT 0,
      wasModified INTEGER NOT NULL DEFAULT 0,
      wasDeleted INTEGER NOT NULL DEFAULT 0,
      FOREIGN KEY (task_template_id) REFERENCES TaskTemplates(id) ON DELETE CASCADE,
      FOREIGN KEY (workplan_id) REFERENCES WorkPlans(id) ON DELETE CASCADE
  );
  ''';

  static const String _createSubtasksTable = '''
  CREATE TABLE Subtasks (
      id TEXT PRIMARY KEY,
      subTaskTemplateId TEXT NOT NULL,
      taskId TEXT NOT NULL,
      content TEXT NOT NULL,
      is_completed INTEGER NOT NULL DEFAULT 0,
      position INTEGER NOT NULL,
      FOREIGN KEY (subTaskTemplateId) REFERENCES SubtaskTemplates(id) ON DELETE CASCADE,
      FOREIGN KEY (taskId) REFERENCES Tasks(id) ON DELETE CASCADE
  );
  ''';

  static const String _createTagsTable = '''
  CREATE TABLE Tags (
      id TEXT PRIMARY KEY,
      name TEXT NOT NULL UNIQUE,
      color INTEGER NOT NULL
  );
  ''';

  static const String _createTaskTemplateTagsTable = '''
  CREATE TABLE TaskTemplateTags (
      taskTemplateId TEXT NOT NULL,
      tagId TEXT NOT NULL,
      PRIMARY KEY (taskTemplateId, tagId),
      FOREIGN KEY (taskTemplateId) REFERENCES TaskTemplates(id) ON DELETE CASCADE,
      FOREIGN KEY (tagId) REFERENCES Tags(id) ON DELETE CASCADE
  );
  ''';

  static const String _createTaskTagsTable = '''
  CREATE TABLE TaskTags (
      taskId TEXT NOT NULL,
      tagId TEXT NOT NULL,
      PRIMARY KEY (taskId, tagId),
      FOREIGN KEY (taskId) REFERENCES Tasks(id) ON DELETE CASCADE,
      FOREIGN KEY (tagId) REFERENCES Tags(id) ON DELETE CASCADE
  );
  ''';

  static const String _createNotesTable = '''
  CREATE TABLE Notes (
      id TEXT PRIMARY KEY,
      noteGroupId TEXT,
      content TEXT,
      createdAt TEXT NOT NULL,
      updatedAt TEXT
  );
  ''';

  static const String _createAttachmentsTable = '''
  CREATE TABLE Attachments (
      id TEXT PRIMARY KEY,
      noteId TEXT NOT NULL,
      filePath TEXT NOT NULL,
      fileName TEXT,
      fileType TEXT,
      FOREIGN KEY (noteId) REFERENCES Notes(id) ON DELETE CASCADE
  );
  ''';

  static const String _createRecurrenceExceptionsTable = '''
  CREATE TABLE RecurrenceExceptions (
      id TEXT PRIMARY KEY,
      task_template_id TEXT NOT NULL,
      original_date TEXT NOT NULL,
      is_user_generated INTEGER NOT NULL,
      FOREIGN KEY (task_template_id) REFERENCES TaskTemplates(id) ON DELETE CASCADE
  );
  ''';
}
