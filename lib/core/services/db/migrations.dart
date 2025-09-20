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
    'CREATE INDEX IF NOT EXISTS idx_task_templates_project_id ON TaskTemplates(projectId);',
    'CREATE INDEX IF NOT EXISTS idx_tasks_project_id ON Tasks(projectId);',
    'CREATE INDEX IF NOT EXISTS idx_subtask_templates_task_template_id ON SubtaskTemplates(taskTemplateId);',
    'CREATE INDEX IF NOT EXISTS idx_tasks_task_template_id ON Tasks(taskTemplateId);',
    'CREATE INDEX IF NOT EXISTS idx_tasks_workPlanId ON Tasks(workPlanId);',
    'CREATE INDEX IF NOT EXISTS idx_subtasks_taskId ON Subtasks(taskId);',
    'CREATE INDEX IF NOT EXISTS idx_task_template_tags_tag_id ON TaskTemplateTags(tagId);',
    'CREATE INDEX IF NOT EXISTS idx_task_tags_tag_id ON TaskTags(tagId);',
    'CREATE INDEX IF NOT EXISTS idx_attachments_noteId ON Attachments(noteId);',
    'CREATE INDEX IF NOT EXISTS idx_tasks_date ON Tasks(date);',
    'CREATE INDEX IF NOT EXISTS idx_tasks_wasDeleted ON Tasks(wasDeleted);',
    'CREATE INDEX IF NOT EXISTS idx_notes_noteGroupId ON Notes(noteGroupId);',
    'CREATE INDEX IF NOT EXISTS idx_task_templates_filters ON TaskTemplates(isActive, isScheduled);',
    'CREATE INDEX IF NOT EXISTS idx_recurrence_exceptions_task_template_id ON RecurrenceExceptions(taskTemplateId);',
  ];

  static const String _createProjectsTable = '''
  CREATE TABLE Projects (
      projectId TEXT PRIMARY KEY,
      name TEXT NOT NULL UNIQUE,
      color INTEGER
  );
  ''';

  static const String _createWorkPlansTable = '''
  CREATE TABLE WorkPlans (
      workPlanId TEXT PRIMARY KEY,
      monthYear TEXT NOT NULL UNIQUE,
      status TEXT NOT NULL CHECK(status IN ('active', 'closed'))
  );
  ''';

  static const String _createTaskTemplatesTable = '''
  CREATE TABLE TaskTemplates (
      taskTemplateId TEXT PRIMARY KEY,
      projectId TEXT,
      noteGroupId TEXT NOT NULL,
      title TEXT NOT NULL,
      description TEXT,
      rrule TEXT,
      priority INTEGER NOT NULL,
      date TEXT NOT NULL,
      startTime INTEGER,
      endTime INTEGER,
      location TEXT,
      color INTEGER NOT NULL,
      isScheduled INTEGER NOT NULL DEFAULT 0,
      isActive INTEGER NOT NULL DEFAULT 1,
      FOREIGN KEY (projectId) REFERENCES Projects(projectId) ON DELETE SET NULL
  );
  ''';

  static const String _createSubtaskTemplatesTable = '''
  CREATE TABLE SubtaskTemplates (
      subtaskTemplateId TEXT PRIMARY KEY,
      taskTemplateId TEXT NOT NULL,
      content TEXT NOT NULL,
      position INTEGER NOT NULL,
      FOREIGN KEY (taskTemplateId) REFERENCES TaskTemplates(taskTemplateId) ON DELETE CASCADE
  );
  ''';

  static const String _createTasksTable = '''
  CREATE TABLE Tasks (
      taskId TEXT PRIMARY KEY,
      taskTemplateId TEXT,
      projectId TEXT,
      workPlanId TEXT,
      noteGroupId TEXT NOT NULL,
      title TEXT NOT NULL,
      description TEXT,
      date TEXT NOT NULL,
      startTime INTEGER,
      endTime INTEGER,
      location TEXT,
      color INTEGER NOT NULL,
      isCompleted INTEGER NOT NULL DEFAULT 0,
      wasAdded INTEGER NOT NULL DEFAULT 0,
      wasModified INTEGER NOT NULL DEFAULT 0,
      wasDeleted INTEGER NOT NULL DEFAULT 0,
      FOREIGN KEY (taskTemplateId) REFERENCES TaskTemplates(taskTemplateId) ON DELETE CASCADE,
      FOREIGN KEY (workPlanId) REFERENCES WorkPlans(workPlanId) ON DELETE CASCADE
  );
  ''';

  static const String _createSubtasksTable = '''
  CREATE TABLE Subtasks (
      subtaskId TEXT PRIMARY KEY,
      subTaskTemplateId TEXT NOT NULL,
      taskId TEXT NOT NULL,
      content TEXT NOT NULL,
      isCompleted INTEGER NOT NULL DEFAULT 0,
      position INTEGER NOT NULL,
      FOREIGN KEY (subTaskTemplateId) REFERENCES SubtaskTemplates(subtaskTemplateId) ON DELETE CASCADE,
      FOREIGN KEY (taskId) REFERENCES Tasks(taskId) ON DELETE CASCADE
  );
  ''';

  static const String _createTagsTable = '''
  CREATE TABLE Tags (
      tagId TEXT PRIMARY KEY,
      name TEXT NOT NULL UNIQUE,
      color INTEGER NOT NULL
  );
  ''';

  static const String _createTaskTemplateTagsTable = '''
    CREATE TABLE TaskTemplateTags (
      taskTemplateId TEXT NOT NULL,
      tagId TEXT NOT NULL,
      PRIMARY KEY (taskTemplateId, tagId),
      FOREIGN KEY (taskTemplateId) REFERENCES TaskTemplates(taskTemplateId) ON DELETE CASCADE,
      FOREIGN KEY (tagId) REFERENCES Tags(tagId) ON DELETE CASCADE
  );
  ''';

  static const String _createTaskTagsTable = '''
  CREATE TABLE TaskTags (
      taskId TEXT NOT NULL,
      tagId TEXT NOT NULL,
      PRIMARY KEY (taskId, tagId),
      FOREIGN KEY (taskId) REFERENCES Tasks(taskId) ON DELETE CASCADE,
      FOREIGN KEY (tagId) REFERENCES Tags(tagId) ON DELETE CASCADE
  );
  ''';

  static const String _createNotesTable = '''
  CREATE TABLE Notes (
      noteId TEXT PRIMARY KEY,
      noteGroupId TEXT,
      content TEXT,
      createdAt TEXT NOT NULL,
      updatedAt TEXT
  );
  ''';

  static const String _createAttachmentsTable = '''
  CREATE TABLE Attachments (
      attachmentId TEXT PRIMARY KEY,
      noteId TEXT NOT NULL,
      filePath TEXT NOT NULL,
      fileName TEXT,
      fileType TEXT,
      FOREIGN KEY (noteId) REFERENCES Notes(noteId) ON DELETE CASCADE
  );
  ''';

  static const String _createRecurrenceExceptionsTable = '''
  CREATE TABLE RecurrenceExceptions (
      recurrenceExceptionId TEXT PRIMARY KEY,
      taskTemplateId TEXT NOT NULL,
      originalDate TEXT NOT NULL,
      isUserGenerated INTEGER NOT NULL,
      FOREIGN KEY (taskTemplateId) REFERENCES TaskTemplates(taskTemplateId) ON DELETE CASCADE
  );
  ''';
}
