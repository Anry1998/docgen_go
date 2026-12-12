PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS cases (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,                  -- Чье дело (ссылка на users)
    preset_code TEXT,                          -- Код YAML-шаблона ('158_2', '228_1' или NULL для пустого)

    -- Основные реквизиты
    kusp_number TEXT NOT NULL,                 -- Номер КУСП
    kusp_date TEXT NOT NULL,                   -- Дата регистрации КУСП (YYYY-MM-DD)
    criminal_case_number TEXT,                 -- Номер уголовного дела (появляется после ВУД)
    article_uk TEXT NOT NULL,                  -- Статья УК РФ (например, "ч. 2 ст. 158 УК РФ")
    fabula TEXT,                               -- Базовая фабула происшествия

    -- Общий статус дела в плане: 'active' (в работе) | 'suspended' (приостановлено) | 'finished' (окончено)
    status TEXT NOT NULL DEFAULT 'active',

    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_cases_user_id ON cases(user_id);
