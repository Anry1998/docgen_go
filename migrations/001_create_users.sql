PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,             -- Логин в системе
    full_name TEXT NOT NULL,                   -- ФИО полностью (для шапок документов)
    rank TEXT,                                 -- Звание (например, "лейтенант юстиции")
    position TEXT,                             -- Должность (например, "следователь СО")
    department TEXT,                           -- Наименование органа / отдела
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
