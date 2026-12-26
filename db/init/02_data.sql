SET NAMES utf8mb4;
USE `pc_configurator`;

INSERT INTO `manufacturer` (`manufacturer_id`, `name`, `country`) VALUES
  (1,  'Intel',           'США'),
  (2,  'AMD',             'США'),
  (3,  'ASUS',            'Тайвань'),
  (4,  'MSI',             'Тайвань'),
  (5,  'Gigabyte',        'Тайвань'),
  (6,  'Kingston',        'США'),
  (7,  'Corsair',         'США'),
  (8,  'Samsung',         'Південна Корея'),
  (9,  'Seagate',         'США'),
  (10, 'NZXT',            'США'),
  (11, 'be quiet!',       'Німеччина'),
  (12, 'Cooler Master',   'Тайвань'),
  (13, 'Deepcool',        'Китай'),
  (14, 'Western Digital', 'США');

INSERT INTO `category` (`category_id`, `name`) VALUES
  (1, 'Процесор'),
  (2, 'Материнська плата'),
  (3, 'ОЗП'),
  (4, 'Відеокарта'),
  (5, 'Накопичувач'),
  (6, 'Блок живлення'),
  (7, 'Корпус');

INSERT INTO `component` (`component_id`, `name`, `price`, `tdp_w`, `manufacturer_id`, `category_id`) VALUES
  (1,  'Ryzen 5 7600X',                 9800.00, 105, 2, 1),
  (2,  'Ryzen 7 7800X3D',              17900.00, 120, 2, 1),
  (3,  'Core i5-13600K',               12500.00, 125, 1, 1),
  (4,  'Core i7-13700K',               16200.00, 125, 1, 1),
  (5,  'Ryzen 5 5600',                  5200.00,  65, 2, 1),
  (6,  'TUF GAMING B650-PLUS',          8900.00, NULL, 3, 2),
  (7,  'MAG B650M MORTAR WIFI',         7700.00, NULL, 4, 2),
  (8,  'B760 AORUS ELITE',              8400.00, NULL, 5, 2),
  (9,  'PRIME B760M-K D4',              3900.00, NULL, 3, 2),
  (10, 'B550 GAMING PLUS',              4300.00, NULL, 4, 2),
  (11, 'FURY Beast 16GB DDR5-5600',     2600.00, NULL, 6, 3),
  (12, 'Vengeance 32GB (2x16) DDR5-6000', 5400.00, NULL, 7, 3),
  (13, 'FURY Beast 16GB DDR4-3200',     1500.00, NULL, 6, 3),
  (14, 'Vengeance LPX 32GB (2x16) DDR4-3600', 3300.00, NULL, 7, 3),
  (15, 'Dual GeForce RTX 4060 OC',     15500.00, 115, 3, 4),
  (16, 'GeForce RTX 4070 Ventus 2X',   25800.00, 200, 4, 4),
  (17, 'Radeon RX 7800 XT Gaming OC',  28900.00, 263, 5, 4),
  (18, '980 PRO 1TB NVMe',              5600.00,   7, 8, 5),
  (19, 'NV2 500GB NVMe',                1700.00,   4, 6, 5),
  (20, 'Barracuda 2TB HDD',             2300.00,   6, 9, 5),
  (21, '870 EVO 1TB SATA',              3800.00,   4, 8, 5),
  (22, 'RM750e 750W',                   3900.00, NULL, 7, 6),
  (23, 'Pure Power 12 M 650W',          3300.00, NULL, 11, 6),
  (24, 'MWE Gold 850W',                 5200.00, NULL, 12, 6),
  (25, 'H510',                          3200.00, NULL, 10, 7),
  (26, '4000D Airflow',                 4100.00, NULL, 7, 7),
  (27, 'MATREXX 40',                    2000.00, NULL, 13, 7),
  (28, 'NR200',                         5800.00, NULL, 12, 7);

INSERT INTO `cpu` (`component_id`, `socket`, `cores`, `threads`, `base_clock_ghz`) VALUES
  (1, 'AM5',     6, 12, 4.7),
  (2, 'AM5',     8, 16, 4.2),
  (3, 'LGA1700', 14, 20, 3.5),
  (4, 'LGA1700', 16, 24, 3.4),
  (5, 'AM4',     6, 12, 3.5);

INSERT INTO `motherboard` (`component_id`, `socket`, `memory_type`, `form_factor`, `ram_slots`) VALUES
  (6,  'AM5',     'DDR5', 'ATX',  4),
  (7,  'AM5',     'DDR5', 'mATX', 4),
  (8,  'LGA1700', 'DDR5', 'ATX',  4),
  (9,  'LGA1700', 'DDR4', 'mATX', 2),
  (10, 'AM4',     'DDR4', 'ATX',  4);

INSERT INTO `ram` (`component_id`, `memory_type`, `capacity_gb`, `frequency_mhz`) VALUES
  (11, 'DDR5', 16, 5600),
  (12, 'DDR5', 32, 6000),
  (13, 'DDR4', 16, 3200),
  (14, 'DDR4', 32, 3600);

INSERT INTO `gpu` (`component_id`, `vram_gb`, `length_mm`) VALUES
  (15,  8, 227),
  (16, 12, 242),
  (17, 16, 302);

INSERT INTO `storage` (`component_id`, `interface`, `capacity_gb`) VALUES
  (18, 'NVMe', 1000),
  (19, 'NVMe',  500),
  (20, 'SATA', 2000),
  (21, 'SATA', 1000);

INSERT INTO `psu` (`component_id`, `power_w`) VALUES
  (22, 750),
  (23, 650),
  (24, 850);

INSERT INTO `pc_case` (`component_id`, `form_factor`, `max_gpu_length_mm`) VALUES
  (25, 'ATX',  381),
  (26, 'ATX',  360),
  (27, 'mATX', 320),
  (28, 'ITX',  330);

INSERT INTO `app_user` (`user_id`, `email`, `full_name`, `created_at`) VALUES
  (1, 'olena.kovalenko@example.com',   'Олена Коваленко',  '2026-01-12 10:15:00'),
  (2, 'andrii.shevchenko@example.com', 'Андрій Шевченко',  '2026-02-03 14:40:00'),
  (3, 'maria.bondarenko@example.com',  'Марія Бондаренко', '2026-02-20 09:05:00'),
  (4, 'ivan.melnyk@example.com',       'Іван Мельник',     '2026-03-08 18:30:00'),
  (5, 'sofia.tkachenko@example.com',   'Софія Ткаченко',   '2026-03-25 12:00:00'),
  (6, 'dmytro.kravchuk@example.com',   'Дмитро Кравчук',   '2026-04-02 16:45:00');

INSERT INTO `configuration` (`configuration_id`, `user_id`, `name`, `created_at`) VALUES
  (1, 1, 'Ігровий ПК на AM5',          '2026-01-15 20:10:00'),
  (2, 1, 'Бюджетний ПК на AM4',        '2026-02-01 11:25:00'),
  (3, 2, 'Компактна збірка Intel DDR4', '2026-02-10 19:00:00'),
  (4, 3, 'Компактний ПК на AM5',       '2026-03-02 13:30:00'),
  (5, 4, 'Збірка Intel DDR5',          '2026-03-15 17:20:00'),
  (6, 5, 'Чернетка',                   '2026-04-01 08:50:00');

INSERT INTO `configuration_item` (`configuration_id`, `component_id`, `quantity`) VALUES
  (1, 1, 1), (1, 6, 1), (1, 12, 1), (1, 16, 1), (1, 18, 1), (1, 22, 1), (1, 26, 1),
  (2, 5, 1), (2, 10, 1), (2, 13, 2), (2, 19, 1), (2, 21, 1), (2, 23, 1), (2, 25, 1),
  (3, 4, 1), (3, 9, 1), (3, 14, 2), (3, 15, 1), (3, 21, 1), (3, 24, 1), (3, 27, 1),
  (4, 2, 1), (4, 7, 1), (4, 12, 1), (4, 17, 1), (4, 18, 1), (4, 24, 1), (4, 27, 1),
  (5, 3, 1), (5, 8, 1), (5, 11, 2), (5, 16, 1), (5, 19, 1), (5, 22, 1), (5, 25, 1);

INSERT INTO `manufacturer` (`manufacturer_id`, `name`, `country`) VALUES
  (15, 'Seasonic',       'Тайвань'),
  (16, 'Fractal Design', 'Швеція'),
  (17, 'G.Skill',        'Тайвань'),
  (18, 'Crucial',        'США'),
  (19, 'ASRock',         'Тайвань'),
  (20, 'Lian Li',        'Тайвань');

INSERT INTO `category` (`category_id`, `name`) VALUES
  (8,  'Кулер ЦП'),
  (9,  'Корпусний вентилятор'),
  (10, 'Звукова карта');

INSERT INTO `component` (`component_id`, `name`, `price`, `tdp_w`, `manufacturer_id`, `category_id`) VALUES
  (29, 'Core i9-14900K',                      24900.00, 125,  1, 1),
  (30, 'Core Ultra 7 265K',                   18400.00, 125,  1, 1),
  (31, 'Ryzen 9 7950X',                       26500.00, 170,  2, 1),
  (32, 'Ryzen 7 5700X3D',                      9400.00, 105,  2, 1),
  (33, 'Core i3-12100F',                       3900.00,  58,  1, 1),
  (34, 'Z790 PG Lightning',                    8600.00, NULL, 19, 2),
  (35, 'ROG STRIX B650E-I GAMING WIFI',       13200.00, NULL,  3, 2),
  (36, 'Z890 AORUS PRO ICE',                  14800.00, NULL,  5, 2),
  (37, 'B550M Pro4',                           3700.00, NULL, 19, 2),
  (38, 'MPG B760I EDGE WIFI',                  9100.00, NULL,  4, 2),
  (39, 'Trident Z5 Neo 32GB (2x16) DDR5-6000', 5900.00, NULL, 17, 3),
  (40, 'Ripjaws S5 64GB (2x32) DDR5-6400',    10200.00, NULL, 17, 3),
  (41, 'Pro 32GB (2x16) DDR5-5600',            4800.00, NULL, 18, 3),
  (42, 'Ripjaws V 16GB (2x8) DDR4-3600',       1750.00, NULL, 17, 3),
  (43, 'Basics 8GB DDR4-2666',                  850.00, NULL, 18, 3),
  (44, 'Dominator Titanium 64GB DDR5-7200',   14500.00, NULL,  7, 3),
  (45, 'TUF Gaming GeForce RTX 4070 Ti SUPER',38500.00, 285,  3, 4),
  (46, 'Gaming X Slim GeForce RTX 4080 SUPER',49200.00, 320,  4, 4),
  (47, 'ROG Strix GeForce RTX 4090 OC',       89500.00, 450,  3, 4),
  (48, 'Radeon RX 7600 WindForce OC',         12400.00, 165,  5, 4),
  (49, 'Radeon RX 7900 XTX Gaming OC',        44900.00, 355,  5, 4),
  (50, 'GeForce RTX 3060 Ventus 2X OC',       12900.00, 170,  4, 4),
  (51, 'GeForce GTX 1650 Dual Mini OC',        6400.00,  75,  3, 4),
  (52, '990 PRO 2TB NVMe',                     8200.00,   8,  8, 5),
  (53, '990 PRO 4TB NVMe',                    15600.00,   9,  8, 5),
  (54, 'KC3000 1TB NVMe',                      3900.00,   6,  6, 5),
  (55, 'P3 Plus 2TB NVMe',                     5100.00,   5, 18, 5),
  (56, 'MX500 1TB SATA',                       3100.00,   4, 18, 5),
  (57, 'IronWolf 4TB HDD',                     4700.00,   7,  9, 5),
  (58, 'FOCUS GX-750 750W',                    5100.00, NULL, 15, 6),
  (59, 'VERTEX GX-1000 1000W',                 9400.00, NULL, 15, 6),
  (60, 'PRIME TX-1300 1300W',                 19800.00, NULL, 15, 6),
  (61, 'System Power 10 550W',                 2400.00, NULL, 11, 6),
  (62, 'Dark Power 13 850W',                  10800.00, NULL, 11, 6),
  (63, 'RM1000x Shift 1000W',                  8900.00, NULL,  7, 6),
  (64, 'MWE Bronze 450W',                      1950.00, NULL, 12, 6),
  (65, 'North Charcoal Black',                 6700.00, NULL, 16, 7),
  (66, 'Meshify 2 XL',                         9200.00, NULL, 16, 7),
  (67, 'Terra Graphite',                       8400.00, NULL, 16, 7),
  (68, 'Lancool 216',                          4900.00, NULL, 20, 7),
  (69, 'A3-mATX',                              3600.00, NULL, 20, 7),
  (70, 'H7 Flow',                              5900.00, NULL, 10, 7);

INSERT INTO `cpu` (`component_id`, `socket`, `cores`, `threads`, `base_clock_ghz`) VALUES
  (29, 'LGA1700', 24, 32, 3.2),
  (30, 'LGA1851', 20, 20, 3.9),
  (31, 'AM5',     16, 32, 4.5),
  (32, 'AM4',      8, 16, 3.0),
  (33, 'LGA1700',  4,  8, 3.3);

INSERT INTO `motherboard` (`component_id`, `socket`, `memory_type`, `form_factor`, `ram_slots`) VALUES
  (34, 'LGA1700', 'DDR5', 'ATX',  4),
  (35, 'AM5',     'DDR5', 'ITX',  2),
  (36, 'LGA1851', 'DDR5', 'ATX',  4),
  (37, 'AM4',     'DDR4', 'mATX', 4),
  (38, 'LGA1700', 'DDR5', 'ITX',  2);

INSERT INTO `ram` (`component_id`, `memory_type`, `capacity_gb`, `frequency_mhz`) VALUES
  (39, 'DDR5', 32, 6000),
  (40, 'DDR5', 64, 6400),
  (41, 'DDR5', 32, 5600),
  (42, 'DDR4', 16, 3600),
  (43, 'DDR4',  8, 2666),
  (44, 'DDR5', 64, 7200);

INSERT INTO `gpu` (`component_id`, `vram_gb`, `length_mm`) VALUES
  (45, 16, 305),
  (46, 16, 322),
  (47, 24, 358),
  (48,  8, 282),
  (49, 24, 331),
  (50, 12, 235),
  (51,  4, 200);

INSERT INTO `storage` (`component_id`, `interface`, `capacity_gb`) VALUES
  (52, 'NVMe', 2000),
  (53, 'NVMe', 4000),
  (54, 'NVMe', 1000),
  (55, 'NVMe', 2000),
  (56, 'SATA', 1000),
  (57, 'SATA', 4000);

INSERT INTO `psu` (`component_id`, `power_w`) VALUES
  (58,  750),
  (59, 1000),
  (60, 1300),
  (61,  550),
  (62,  850),
  (63, 1000),
  (64,  450);

INSERT INTO `pc_case` (`component_id`, `form_factor`, `max_gpu_length_mm`) VALUES
  (65, 'ATX',  355),
  (66, 'ATX',  549),
  (67, 'ITX',  322),
  (68, 'ATX',  392),
  (69, 'mATX', 415),
  (70, 'ATX',  400);

INSERT INTO `app_user` (`user_id`, `email`, `full_name`, `created_at`) VALUES
  (7,  'taras.lysenko@example.com',     'Тарас Лисенко',     '2026-04-10 11:20:00'),
  (8,  'natalia.savchenko@example.com', 'Наталія Савченко',  '2026-04-18 15:05:00'),
  (9,  'oleksandr.moroz@example.com',   'Олександр Мороз',   '2026-05-02 19:40:00'),
  (10, 'yulia.petrenko@example.com',    'Юлія Петренко',     '2026-05-14 08:55:00'),
  (11, 'maksym.boiko@example.com',      'Максим Бойко',      '2026-06-01 13:10:00'),
  (12, 'kateryna.rudenko@example.com',  'Катерина Руденко',  '2026-06-19 17:30:00');

INSERT INTO `configuration` (`configuration_id`, `user_id`, `name`, `created_at`) VALUES
  (7,  2,  'Робоча станція 4K відеомонтаж', '2026-04-12 14:00:00'),
  (8,  7,  'Міні-ПК ITX на AM5',            '2026-04-20 18:15:00'),
  (9,  8,  'Офісний бюджетний ПК',          '2026-05-05 10:30:00'),
  (10, 9,  'Флагман AI та рендерингу',      '2026-05-18 21:00:00'),
  (11, 10, 'Універсальний mATX на AM4',     '2026-06-03 12:45:00'),
  (12, 11, 'Майбутній апгрейд (чернетка)',  '2026-06-21 09:15:00');

INSERT INTO `configuration_item` (`configuration_id`, `component_id`, `quantity`) VALUES
  (7, 29, 1), (7, 34, 1), (7, 40, 1), (7, 46, 1), (7, 52, 1), (7, 57, 1), (7, 59, 1), (7, 68, 1),
  (8, 2, 1), (8, 35, 1), (8, 39, 1), (8, 16, 1), (8, 54, 1), (8, 58, 1), (8, 67, 1),
  (9, 33, 1), (9, 9, 1), (9, 43, 2), (9, 51, 1), (9, 56, 1), (9, 64, 1), (9, 27, 1),
  (10, 31, 1), (10, 6, 1), (10, 44, 2), (10, 47, 1), (10, 53, 1), (10, 60, 1), (10, 66, 1),
  (11, 32, 1), (11, 37, 1), (11, 42, 2), (11, 48, 1), (11, 55, 1), (11, 61, 1), (11, 69, 1);
