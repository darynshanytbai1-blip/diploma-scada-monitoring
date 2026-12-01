-- SQLite. Іске қосу: sqlite3 diploma.db < db/schema.sql
PRAGMA foreign_keys = ON;

CREATE TABLE roles (
  id INTEGER PRIMARY KEY,
  name VARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE users (
  id INTEGER PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES roles(id),
  full_name VARCHAR(100) NOT NULL,
  login VARCHAR(50) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  email VARCHAR(100) NOT NULL,
  created_at DATE NOT NULL
);
CREATE TABLE workshops (
  id INTEGER PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  location VARCHAR(100) NOT NULL
);
CREATE TABLE equipment (
  id INTEGER PRIMARY KEY,
  workshop_id INTEGER NOT NULL REFERENCES workshops(id),
  name VARCHAR(100) NOT NULL,
  type VARCHAR(50) NOT NULL,
  status VARCHAR(20) NOT NULL
);
CREATE TABLE parameters (
  id INTEGER PRIMARY KEY,
  equipment_id INTEGER NOT NULL REFERENCES equipment(id),
  name VARCHAR(100) NOT NULL,
  unit VARCHAR(20) NOT NULL,
  min_value REAL NOT NULL,
  max_value REAL NOT NULL,
  CHECK (min_value < max_value)
);
CREATE TABLE measurements (
  id INTEGER PRIMARY KEY,
  parameter_id INTEGER NOT NULL REFERENCES parameters(id),
  value REAL NOT NULL,
  measured_at DATETIME NOT NULL
);
CREATE TABLE alarms (
  id INTEGER PRIMARY KEY,
  measurement_id INTEGER NOT NULL UNIQUE REFERENCES measurements(id),
  acknowledged_by INTEGER REFERENCES users(id),
  severity VARCHAR(10) NOT NULL,
  message VARCHAR(200) NOT NULL,
  acknowledged_at DATETIME
);
CREATE TABLE commands (
  id INTEGER PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id),
  parameter_id INTEGER NOT NULL REFERENCES parameters(id),
  setpoint REAL NOT NULL,
  status VARCHAR(20) NOT NULL,
  created_at DATETIME NOT NULL
);
CREATE TABLE notifications (
  id INTEGER PRIMARY KEY,
  alarm_id INTEGER NOT NULL REFERENCES alarms(id),
  user_id INTEGER NOT NULL REFERENCES users(id),
  channel VARCHAR(20) NOT NULL,
  sent_at DATETIME NOT NULL
);
CREATE TABLE audit_log (
  id INTEGER PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id),
  action VARCHAR(200) NOT NULL,
  created_at DATETIME NOT NULL
);

INSERT INTO roles VALUES (1,'Оператор'),(2,'Инженер-технолог'),(3,'Әкімші'),(4,'Диспетчер'),(5,'Аудитор');
INSERT INTO users VALUES
 (1,1,'Серік Айдос','operator1','demo_hash_1','a.serik@example.kz','2026-09-01'),
 (2,2,'Омарова Дана','engineer1','demo_hash_2','d.omarova@example.kz','2026-09-01'),
 (3,3,'Ким Сергей','admin1','demo_hash_3','s.kim@example.kz','2026-09-01'),
 (4,4,'Нұрлан Ержан','dispatcher1','demo_hash_4','e.nurlan@example.kz','2026-09-05'),
 (5,1,'Ахметова Аружан','operator2','demo_hash_5','a.akhmetova@example.kz','2026-09-10');
INSERT INTO workshops VALUES
 (1,'Мұнай дайындау цехы','1-алаң'),(2,'Сорғы станциясы','2-алаң'),(3,'Резервуар паркі','3-алаң'),
 (4,'Пеш қондырғысы','1-алаң'),(5,'Компрессор станциясы','4-алаң');
INSERT INTO equipment VALUES
 (1,2,'Н-101','Сорғы','Жұмыста'),(2,1,'С-201','Сепаратор','Жұмыста'),(3,3,'РВС-1','Резервуар','Жұмыста'),
 (4,4,'П-301','Пеш','Тоқтаған'),(5,5,'К-401','Компрессор','Жұмыста');
INSERT INTO parameters VALUES
 (1,1,'Шығыс қысымы','бар',5,16),(2,2,'Сепаратор қысымы','бар',2,8),(3,3,'Мұнай деңгейі','м',1,10),
 (4,4,'Шығыс температурасы','°C',40,90),(5,5,'Діріл','мм/с',0,7);
INSERT INTO measurements VALUES
 (1,1,18.4,'2026-12-01 14:32:00'),(2,2,8.9,'2026-12-01 13:10:00'),(3,3,10.6,'2026-12-01 11:05:00'),
 (4,4,96.0,'2026-12-01 09:47:00'),(5,5,8.2,'2026-12-01 08:15:00'),(6,1,12.1,'2026-12-01 14:00:00'),
 (7,3,6.4,'2026-12-01 12:00:00');
INSERT INTO alarms VALUES
 (1,1,NULL,'Жоғары','Н-101 қысымы шектен асты',NULL),
 (2,2,1,'Орташа','С-201 қысымы жоғары','2026-12-01 13:12:00'),
 (3,3,5,'Орташа','РВС-1 деңгейі жоғары','2026-12-01 11:08:00'),
 (4,4,1,'Орташа','П-301 температурасы жоғары','2026-12-01 09:50:00'),
 (5,5,5,'Жоғары','К-401 дірілі жоғары','2026-12-01 08:17:00');
INSERT INTO commands VALUES
 (1,1,4,70,'Орындалды','2026-12-01 09:52:00'),(2,5,5,4.5,'Орындалды','2026-12-01 08:20:00'),
 (3,5,5,6,'Орындалды','2026-12-01 10:30:00'),(4,1,2,5,'Орындалды','2026-12-01 13:14:00'),
 (5,1,1,12,'Күтуде','2026-12-01 14:35:00');
INSERT INTO notifications VALUES
 (1,1,1,'web','2026-12-01 14:32:01'),(2,1,2,'email','2026-12-01 14:32:05'),(3,2,1,'web','2026-12-01 13:10:01'),
 (4,4,2,'email','2026-12-01 09:47:04'),(5,5,5,'web','2026-12-01 08:15:01');
INSERT INTO audit_log VALUES
 (1,5,'Дабылды растау №5','2026-12-01 08:17:00'),(2,5,'К-401 уставкасы өзгертілді','2026-12-01 08:20:00'),
 (3,1,'Дабылды растау №4','2026-12-01 09:50:00'),(4,1,'П-301 уставкасы өзгертілді','2026-12-01 09:52:00'),
 (5,1,'Жүйеге кіру','2026-12-01 14:20:00');
