---
created:
  - 2025-08-27 01:37
aliases:
tags:
  - project
  - dev
  - documentation
  - proj-UCIgenda
---
# 3. Modelo de Datos y Esquema Físico  
  
Este documento define el esquema físico de la base de datos SQLite, basado en el modelo lógico de `business_logic.md`. La integridad referencial se fuerza mediante `PRAGMA foreign_keys = ON;`. Las claves primarias son UUIDs almacenados como `TEXT`. Las fechas y horas se almacenan como `TEXT` en formato ISO 8601 y en UTC.  

---
  
## 3.1. Diagrama de Relaciones (ERD)  
  
```mermaid  
erDiagram
    Projects {
        TEXT id PK
        TEXT name
        INTEGER color
    }
    
    WorkPlans {
        TEXT id PK
        TEXT month_year
        TEXT status
    }
    
    TaskTemplates {
        TEXT id PK
        TEXT project_id FK
        TEXT note_group_id
        TEXT title
        TEXT description
        TEXT rrule
        TEXT date
        TEXT startTime
        TEXT endTime
        TEXT location
        INTEGER color
        INTEGER isScheduled
        INTEGER is_active
    }
    
    SubtaskTemplates {
        TEXT id PK
        TEXT taskTemplateId FK
        TEXT content
        INTEGER position
    }
    
    Tasks {
        TEXT id PK
        TEXT task_template_id FK
        TEXT project_id FK
        TEXT workplan_id FK
        TEXT note_group_id
        TEXT title
        TEXT description
        TEXT date
        TEXT startTime
        TEXT endTime
        TEXT location
        INTEGER color
        INTEGER isCompleted
        INTEGER wasAdded
        INTEGER wasModified
        INTEGER wasDeleted
    }
    
    Subtasks {
        TEXT id PK
        TEXT subTaskTemplateId FK
        TEXT taskId FK
        TEXT content
        INTEGER is_completed
        INTEGER position
    }
    
    Tags {
        TEXT id PK
        TEXT name
        INTEGER color
    }
    
    TaskTemplateTags {
        TEXT taskTemplateId FK
        TEXT tagId FK
    }
    
    TaskTags {
        TEXT taskId FK
        TEXT tagId FK
    }
    
    Notes {
        TEXT id PK
        TEXT noteGroupId
        TEXT content
        TEXT createdAt
        TEXT updatedAt
    }
    
    Attachments {
        TEXT id PK
        TEXT noteId FK
        TEXT filePath
        TEXT fileName
        TEXT fileType
    }
    
    RecurrenceExceptions {
        TEXT id PK
        TEXT task_template_id FK
        TEXT original_date
        INTEGER is_user_generated
    }
    
    %% Relaciones
    Projects ||--o{ TaskTemplates : "groups"
    Projects ||--o{ Tasks : "groups"
    WorkPlans ||--o{ Tasks : "contains"
    TaskTemplates ||--o{ SubtaskTemplates : "defines"
    TaskTemplates ||--o{ Tasks : "generates"
    TaskTemplates ||--|{ TaskTemplateTags : "links"
    Tasks ||--|{ TaskTags : "links"
    Tags ||--|{ TaskTemplateTags : "links"
    Tags ||--|{ TaskTags : "links"
    Tasks ||--o{ Subtasks : "instances_of"
    SubtaskTemplates ||--o{ Subtasks : "tracks_state_for"
    Notes }o--|| Attachments : "has"
    TaskTemplates ||--o{ RecurrenceExceptions : "has"
```  
  
## 3.2. Esquema de Tablas (SQLite)  
  
```sqlite  
-- Contenedores
CREATE TABLE Projects (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    color INTEGER
);

CREATE TABLE WorkPlans (
    id TEXT PRIMARY KEY,
    month_year TEXT NOT NULL UNIQUE,
    status TEXT NOT NULL CHECK(status IN ('active', 'closed'))
);

-- Entidades de Plantilla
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

CREATE TABLE SubtaskTemplates (
    id TEXT PRIMARY KEY,
    taskTemplateId TEXT NOT NULL,
    content TEXT NOT NULL,
    position INTEGER NOT NULL,
    FOREIGN KEY (taskTemplateId) REFERENCES TaskTemplates(id) ON DELETE CASCADE
);

-- Entidades de Instancia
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

-- Metadatos y Organización
CREATE TABLE Tags (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    color INTEGER NOT NULL
);

CREATE TABLE TaskTemplateTags (
    taskTemplateId TEXT NOT NULL,
    tagId TEXT NOT NULL,
    PRIMARY KEY (taskTemplateId, tagId),
    FOREIGN KEY (taskTemplateId) REFERENCES TaskTemplates(id) ON DELETE CASCADE,
    FOREIGN KEY (tagId) REFERENCES Tags(id) ON DELETE CASCADE
);

CREATE TABLE TaskTags (
    taskId TEXT NOT NULL,
    tagId TEXT NOT NULL,
    PRIMARY KEY (taskId, tagId),
    FOREIGN KEY (taskId) REFERENCES Tasks(id) ON DELETE CASCADE,
    FOREIGN KEY (tagId) REFERENCES Tags(id) ON DELETE CASCADE
);

-- Notas y Adjuntos
CREATE TABLE Notes (
    id TEXT PRIMARY KEY,
    noteGroupId TEXT,
    content TEXT,
    createdAt TEXT NOT NULL,
    updatedAt TEXT
);

CREATE TABLE Attachments (
    id TEXT PRIMARY KEY,
    noteId TEXT NOT NULL,
    filePath TEXT NOT NULL,
    fileName TEXT,
    fileType TEXT,
    FOREIGN KEY (noteId) REFERENCES Notes(id) ON DELETE CASCADE
);

-- Excepciones a la Recurrencia
CREATE TABLE RecurrenceExceptions (
    id TEXT PRIMARY KEY,
    task_template_id TEXT NOT NULL,
    original_date TEXT NOT NULL,
    is_user_generated INTEGER NOT NULL,
    FOREIGN KEY (task_template_id) REFERENCES TaskTemplates(id) ON DELETE CASCADE
);
```  
  
## 3.3. Índices (SQLite)  
  
Para optimizar el rendimiento de las consultas, especialmente en búsquedas, filtros y uniones (`JOIN`), se definen los siguientes índices.  
  
```sqlite  
-- Índices para claves foráneas (FKs) para acelerar los JOINs  
CREATE INDEX idx_task_templates_project_id ON TaskTemplates(project_id);  
CREATE INDEX idx_tasks_project_id ON Tasks(project_id);  
CREATE INDEX idx_subtask_templates_task_template_id ON SubtaskTemplates(taskTemplateId);  
CREATE INDEX idx_tasks_task_template_id ON Tasks(task_template_id);  
CREATE INDEX idx_tasks_workplan_id ON Tasks(workplan_id);  
CREATE INDEX idx_subtasks_task_id ON Subtasks(taskId);  
CREATE INDEX idx_task_template_tags_tag_id ON TaskTemplateTags(tagId);  
CREATE INDEX idx_task_tags_tag_id ON TaskTags(tagId);  
CREATE INDEX idx_attachments_note_id ON Attachments(noteId);  
  
-- Índices para consultas frecuentes (columnas en cláusulas WHERE)  
  
-- El índice más importante para la vista de calendario y listas diarias  
CREATE INDEX idx_tasks_date ON Tasks(date);  
  
-- Para filtrar rápidamente tareas borradas lógicamente  
CREATE INDEX idx_tasks_was_deleted ON Tasks(wasDeleted);  
  
-- Para buscar todas las notas de una tarea/plantilla  
CREATE INDEX idx_notes_note_group_id ON Notes(noteGroupId);  
  
-- Índice compuesto para la selección de plantillas al crear un WorkPlan  
CREATE INDEX idx_task_templates_filters ON TaskTemplates(is_active, isScheduled);  
  
-- Índice para buscar rápidamente excepciones por plantilla  
CREATE INDEX idx_recurrence_exceptions_task_template_id ON RecurrenceExceptions(task_template_id);  
```

---
### 🔗 -> Related Word
- Link all related words