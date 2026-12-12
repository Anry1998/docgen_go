PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS case_stages (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    case_id INTEGER NOT NULL,                  -- К какому делу относится этап

    stage_code TEXT NOT NULL,                  -- Системный код этапа ('pre_check', 'investigation', 'ending')
    title TEXT NOT NULL,                       -- Название этапа для интерфейса
    sort_order INTEGER NOT NULL DEFAULT 1,     -- Порядковый номер этапа (1, 2, 3...)

    -- Статус этапа: 'pending' (не начат) | 'in_progress' (в работе) | 'completed' (завершен)
    status TEXT NOT NULL DEFAULT 'in_progress',
    decision TEXT,                             -- Итоговое решение этапа (например, 'vud', 'refusal', 'transfer')

    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (case_id) REFERENCES cases(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_case_stages_case_id ON case_stages(case_id);
