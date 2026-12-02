INSERT INTO users (id, full_name, email, password_hash) VALUES
(1, 'Асхат Жолаушиев', 'askhat@mail.com', 'hash1'),
(2, 'Айгерім Нұрланова', 'aigerim@mail.com', 'hash2');

INSERT INTO drugs (id, name, active_substance, category) VALUES
(1, 'Аспирин', 'Ацетилсалицил қышқылы', 'Ауырсынуды басатын'),
(2, 'Ибупрофен', 'Ибупрофен', 'Қабынуға қарсы'),
(3, 'Варфарин', 'Варфарин', 'Қан сұйылтқыш'),
(4, 'Парацетамол', 'Парацетамол', 'Ауырсынуды басатын'),
(5, 'Метформин', 'Метформин', 'Қант диабетіне қарсы');

INSERT INTO user_drugs (id, user_id, drug_id, dose, start_date) VALUES
(1, 1, 1, '100 мг', '2026-11-01'),
(2, 1, 3, '5 мг',   '2026-11-05'),
(3, 2, 2, '400 мг', '2026-11-10'),
(4, 2, 4, '500 мг', '2026-11-12');

INSERT INTO interactions (id, drug_a_id, drug_b_id, description) VALUES
(1, 1, 3, 'Қан кету қаупі күшейеді'),
(2, 1, 2, 'Асқазан-ішек қан кету қаупі артады'),
(3, 2, 3, 'Қан кету қаупі күшейеді');

INSERT INTO checks (id, user_id, checked_at, status) VALUES
(1, 1, '2026-11-06', 'danger'),
(2, 2, '2026-11-12', 'safe'),
(3, 1, '2026-11-20', 'warning');
