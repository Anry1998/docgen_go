PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS stage_blocks (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    stage_id INTEGER NOT NULL,                 -- К какому этапу относится блок

    block_type TEXT NOT NULL,                  -- Тип детали из каталога ('victim', 'suspect', 'witness', 'item', 'omp', 'medical_exam')
    title TEXT NOT NULL,                       -- Заголовок в плане (например, "Потерпевший: Иванов И.И.")
    sort_order INTEGER NOT NULL DEFAULT 1,     -- Порядок блока внутри этапа

    -- Статус выполнения в плане: 'todo' (запланировано) | 'in_progress' (в работе) | 'done' (выполнено)
    status TEXT NOT NULL DEFAULT 'todo',

    -- Галочки-модификаторы (чекбоксы конкретного блока)
    -- Пример: {"is_legal_entity": true, "is_minor": false, "needs_expertise": true}
    flags_json TEXT NOT NULL DEFAULT '{}',

    -- Все заполненные поля блока (ФИО, паспорта, описание вещей, даты)
    payload_json TEXT NOT NULL DEFAULT '{}',

    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (stage_id) REFERENCES case_stages(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_stage_blocks_stage_id ON stage_blocks(stage_id);
