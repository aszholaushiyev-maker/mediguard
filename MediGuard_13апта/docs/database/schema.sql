-- MediGuard database schema (PostgreSQL)
CREATE TABLE users (
  user_id BIGSERIAL PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL,
  email VARCHAR(160) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role VARCHAR(20) NOT NULL CHECK (role IN ('PATIENT','DOCTOR','ADMIN'))
);

CREATE TABLE medicines (
  medicine_id BIGSERIAL PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  active_ingredient VARCHAR(150) NOT NULL,
  dosage_form VARCHAR(80) NOT NULL,
  description TEXT NOT NULL
);

CREATE TABLE interactions (
  interaction_id BIGSERIAL PRIMARY KEY,
  medicine_a_id BIGINT NOT NULL REFERENCES medicines(medicine_id),
  medicine_b_id BIGINT NOT NULL REFERENCES medicines(medicine_id),
  severity VARCHAR(20) NOT NULL CHECK (severity IN ('LOW','MODERATE','HIGH')),
  description TEXT NOT NULL,
  recommendation TEXT NOT NULL,
  CONSTRAINT uq_interaction_pair UNIQUE (medicine_a_id, medicine_b_id),
  CONSTRAINT chk_different_medicines CHECK (medicine_a_id <> medicine_b_id)
);

CREATE TABLE check_sessions (
  session_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES users(user_id),
  checked_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  overall_risk VARCHAR(20) NOT NULL CHECK (overall_risk IN ('NONE','LOW','MODERATE','HIGH'))
);

CREATE TABLE session_medicines (
  session_id BIGINT NOT NULL REFERENCES check_sessions(session_id) ON DELETE CASCADE,
  medicine_id BIGINT NOT NULL REFERENCES medicines(medicine_id),
  dosage_note VARCHAR(200) NOT NULL,
  PRIMARY KEY (session_id, medicine_id)
);

CREATE TABLE reports (
  report_id BIGSERIAL PRIMARY KEY,
  session_id BIGINT NOT NULL REFERENCES check_sessions(session_id),
  doctor_id BIGINT NOT NULL REFERENCES users(user_id),
  report_text TEXT NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Test data: fictional demonstration records, not medical advice.
INSERT INTO users (full_name,email,password_hash,role) VALUES
('Айдана Серік','aidana@example.kz','demo_hash_1','PATIENT'),
('Дәрігер Ерлан','erlan.doctor@example.kz','demo_hash_2','DOCTOR'),
('МедиГард әкімшісі','admin@example.kz','demo_hash_3','ADMIN');

INSERT INTO medicines (name,active_ingredient,dosage_form,description) VALUES
('Cardio-A','ingredient_a','tablet','Демонстрациялық дәрі A'),
('Pain-B','ingredient_b','tablet','Демонстрациялық дәрі B'),
('Vita-C','ingredient_c','capsule','Демонстрациялық дәрі C'),
('Calm-D','ingredient_d','tablet','Демонстрациялық дәрі D');

INSERT INTO interactions (medicine_a_id,medicine_b_id,severity,description,recommendation) VALUES
(1,2,'HIGH','Демонстрациялық жоғары қауіп өзара әсері','Дәрігермен кеңесу қажет'),
(1,3,'LOW','Демонстрациялық төмен деңгейлі өзара әсер','Маманмен тексеру ұсынылады'),
(2,4,'MODERATE','Демонстрациялық орташа қауіп өзара әсері','Қолданар алдында дәрігерден кеңес алу');

INSERT INTO check_sessions (user_id,checked_at,overall_risk) VALUES
(1,'2026-12-01 09:00:00','HIGH'),
(1,'2026-12-01 15:30:00','LOW'),
(1,'2026-12-02 10:15:00','MODERATE');

INSERT INTO session_medicines (session_id,medicine_id,dosage_note) VALUES
(1,1,'Демо: күніне 1 рет'),(1,2,'Демо: қажет кезде'),
(2,1,'Демо: күніне 1 рет'),(2,3,'Демо: күніне 1 рет'),
(3,2,'Демо: қажет кезде'),(3,4,'Демо: кешке');

INSERT INTO reports (session_id,doctor_id,report_text) VALUES
(1,2,'Демонстрациялық есеп: жоғары қауіп жұбы анықталды'),
(2,2,'Демонстрациялық есеп: төмен қауіп деңгейі'),
(3,2,'Демонстрациялық есеп: орташа қауіп деңгейі');

-- Query 1: 4 кестені JOIN арқылы біріктіру.
SELECT u.full_name, cs.session_id, m.name AS medicine_name, cs.overall_risk
FROM users u
JOIN check_sessions cs ON cs.user_id = u.user_id
JOIN session_medicines sm ON sm.session_id = cs.session_id
JOIN medicines m ON m.medicine_id = sm.medicine_id
ORDER BY cs.session_id, m.name;

-- Query 2: GROUP BY арқылы әр қауіп деңгейіндегі тексерулер саны.
SELECT overall_risk, COUNT(*) AS checks_count
FROM check_sessions
GROUP BY overall_risk
ORDER BY overall_risk;
