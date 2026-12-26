# PC Configurator. Лабораторна робота № 5. Адміністрування БД

Дисципліна: Організація баз даних, ННІ ЕІТ, НУ «Чернігівська політехніка»
Автор: Аввакумов Володимир Сергійович, група КІ-251
База даних: pc_configurator, предметна область «Архітектура ПК», 13 таблиць

## Опис проєкту

Тестовий стенд адміністрування СУБД MySQL8.0 для бази даних конфігуратора ПК pc_configurator, яку було спроєктовано в лабораторних роботах № 1–4. У проєкті реалізовано:

- розгортання двох ізольованих серверів MySQL primary та replica у контейнері Docker;
- рольову модель доступу за принципом найменших привілеїв, службові облікові записи та політики паролів і блокування невдалих входів;
- налаштування та аналіз журналів повільних запитів slow_query_log, mysqldumpslow, загального general_log та бінарного log_bin журналів, оптимізацію запиту через EXPLAIN та індексацію;
- автоматизоване резервне копіювання скриптом scripts/backup.sh зі стисненням, ротацією старих архівів і перевіркою відновлення у тимчасову БД (scripts/verify_backup.sh);
- відновлення бази даних на момент часуза координатами бінарного журналу через mysqlbinlog;
- асинхронну GTID-реплікацію primary - replica у режимі super_read_only.

## Стек технологій

СУБД: MySQL 8.0
Контейнеризація: Docker
Автоматизація: скриптова мова Bash з використанням утиліт gzip, find, cron

## Структура репозиторію

```text
obd_avvakumov_lab5/
├── docker-compose.yml
├── .env.example
├── .gitignore
├── .gitattributes
├── README.md
├── conf/
│   ├── primary.cnf
│   └── replica.cnf
├── db/
│   └── init/
│       ├── 01_schema.sql
│       └── 02_data.sql
├── sql/
│   ├── 01_users.sql
│   └── 02_replication.sql
├── scripts/
│   ├── backup.sh
│   └── verify_backup.sh
└── docs/
    └── screenshots/
```

З міркувань безпеки файл .env та директорія backups/ додані до .gitignore, в репозиторії їх немає. Раджу для зручності використовувати linux, wsl, git bash, або інші unix-like системи.

## Інструкція запуску

Підняття контейнерів стенду (primary та replica):

```bash
cp .env.example .env
chmod 644 conf/*.cnf
docker compose up -d
docker compose ps
```

Створення ролей та облікових записів на основному сервері:

```bash
docker compose exec -T primary sh -c 'mysql -uroot -p"$MYSQL_ROOT_PASSWORD"' < sql/01_users.sql
```

## Скриншоти результатів

### 1. Стан контейнерів та перевірка server_id і gtid_mode
![Стан контейнерів](docs/screenshots/01_step1_status.png)

### 2. Перевірка прав доступу та блокування
![Блокування акаунта](docs/screenshots/04_step2_lockout.png)

### 3. Верифікація резервної копії
![Перевірка бекапу](docs/screenshots/10_step4_verify.png)

### 4. Відновлення на момент часу
![PITR відновлення](docs/screenshots/13_step5_pitr_restore.png)

### 5. Статус GTID-реплікації
![Статус реплікації](docs/screenshots/14_step6_init_status.png)

В репозиторії також знаходяться інші скриншоти, які були використані в основному звіті
